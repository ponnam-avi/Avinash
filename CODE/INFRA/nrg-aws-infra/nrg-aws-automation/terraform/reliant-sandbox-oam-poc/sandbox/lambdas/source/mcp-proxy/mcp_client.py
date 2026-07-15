import asyncio
import json
import logging
from typing import Dict, List, Optional, Any, Union
import httpx
from config_models import BackendServer


logger = logging.getLogger(__name__)


class MCPClient:
    """HTTP client for communicating with MCP servers with retry logic"""
    
    def __init__(self, timeout: float = 30.0, max_retries: int = 3):
        self.timeout = timeout
        self.max_retries = max_retries
        self._clients: Dict[str, httpx.AsyncClient] = {}
    
    async def _make_request_with_retry(self, server: BackendServer, request_func, *args, **kwargs):
        """Make request with retry logic"""
        last_exception = None
        
        for attempt in range(self.max_retries):
            try:
                return await request_func(*args, **kwargs)
            except (httpx.RequestError, httpx.HTTPStatusError) as e:
                last_exception = e
                if attempt < self.max_retries - 1:
                    wait_time = 2 ** attempt  # Exponential backoff
                    logger.warning(f"Request to {server.name} failed (attempt {attempt + 1}/{self.max_retries}), retrying in {wait_time}s: {e}")
                    await asyncio.sleep(wait_time)
                else:
                    logger.error(f"Request to {server.name} failed after {self.max_retries} attempts: {e}")
        
        # Re-raise the last exception if all retries failed
        raise last_exception
    
    async def get_client(self, server: BackendServer) -> httpx.AsyncClient:
        """Get or create HTTP client for a server"""
        if server.name not in self._clients:
            self._clients[server.name] = httpx.AsyncClient(
                timeout=httpx.Timeout(server.timeout),
                follow_redirects=True
            )
        return self._clients[server.name]
    
    async def make_request(
        self,
        server: BackendServer,
        method: str,
        path: str,
        data: Optional[Dict[str, Any]] = None,
        params: Optional[Dict[str, str]] = None,
        additional_headers: Optional[Dict[str, str]] = None
    ) -> Dict[str, Any]:
        """Make HTTP request to backend server with retry logic"""
        async def _request():
            client = await self.get_client(server)
            
            # Merge additional headers with server headers
            headers = server.headers.copy()
            if additional_headers:
                headers.update(additional_headers)
            
            # Construct full URL (ignore path parameter and use server URL directly for MCP)
            full_url = server.url
            
            # Make request
            response = await client.request(
                method=method,
                url=full_url,
                json=data,
                params=params,
                headers=headers
            )
            
            response.raise_for_status()
            
            # Log response body for debugging
            response_text = response.text
            logger.debug(f"Raw response from {server.name}: {response_text[:500]}...")
            logger.debug(f"Response headers from {server.name}: {dict(response.headers)}")
            
            # Check if response is Server-Sent Events format
            content_type = response.headers.get("content-type", "")
            if "text/event-stream" in content_type:
                logger.debug(f"Detected SSE response from {server.name}")
                # Parse SSE format (event: message\ndata: {...})
                lines = response_text.strip().split('\n')
                json_data = None
                
                for line in lines:
                    if line.startswith('data: '):
                        json_data = line[6:]  # Remove 'data: ' prefix
                        break
                
                if json_data:
                    try:
                        parsed_response = json.loads(json_data)
                        logger.debug(f"Parsed SSE data from {server.name}: {parsed_response}")
                        return parsed_response
                    except ValueError as e:
                        logger.warning(f"Failed to parse SSE JSON data from {server.name}: {e}")
                        return {"content": response.text, "status_code": response.status_code}
                else:
                    logger.warning(f"No data field found in SSE response from {server.name}")
                    return {"content": response.text, "status_code": response.status_code}
            else:
                # Try to parse as regular JSON response
                try:
                    parsed_response = response.json()
                    logger.debug(f"Parsed response from {server.name}: {parsed_response}")
                    return parsed_response
                except ValueError:
                    logger.warning(f"Failed to parse JSON response from {server.name}: {response_text}")
                    return {"content": response.text, "status_code": response.status_code}
        
        return await self._make_request_with_retry(server, _request)
    
    async def list_resources(self, server: BackendServer) -> List[Dict[str, Any]]:
        """List resources from a backend server"""
        try:
            logger.debug(f"Requesting resources/list from server {server.name}")
            response = await self.make_request(server, "POST", "/", {
                "jsonrpc": "2.0",
                "id": 1,
                "method": "resources/list",
                "params": {}
            })
            
            logger.debug(f"Resources response structure from {server.name}: {response}")
            
            if "result" in response:
                resources = response["result"].get("resources", [])
                logger.debug(f"Extracted {len(resources)} resources from {server.name}: {resources}")
                return resources
            else:
                logger.warning(f"No 'result' field in response from {server.name}: {response}")
            return []
            
        except Exception as e:
            logger.error(f"Failed to list resources from server {server.name}: {e}")
            return []
    
    async def list_tools(self, server: BackendServer) -> List[Dict[str, Any]]:
        """List tools from a backend server"""
        try:
            logger.debug(f"Requesting tools/list from server {server.name}")
            response = await self.make_request(server, "POST", "/", {
                "jsonrpc": "2.0",
                "id": 1,
                "method": "tools/list",
                "params": {}
            })
            
            logger.debug(f"Tools response structure from {server.name}: {response}")
            
            if "result" in response:
                tools = response["result"].get("tools", [])
                logger.debug(f"Raw tools array length: {len(tools)}")
                if len(tools) > 0:
                    logger.debug(f"First tool sample: {tools[0] if tools else 'None'}")
                else:
                    logger.warning(f"Tools array is empty. Response result keys: {list(response['result'].keys())}")
                    logger.debug(f"Full result structure: {response['result']}")
                logger.debug(f"Extracted {len(tools)} tools from {server.name}: {[t.get('name', 'unnamed') for t in tools[:5]]}")
                return tools
            else:
                logger.warning(f"No 'result' field in response from {server.name}: {response}")
            return []
            
        except Exception as e:
            logger.error(f"Failed to list tools from server {server.name}: {e}")
            return []
    
    async def call_tool(
        self,
        server: BackendServer,
        tool_name: str,
        arguments: Dict[str, Any]
    ) -> Dict[str, Any]:
        """Call a tool on a backend server"""
        try:
            response = await self.make_request(server, "POST", "/", {
                "jsonrpc": "2.0",
                "id": 1,
                "method": "tools/call",
                "params": {
                    "name": tool_name,
                    "arguments": arguments
                }
            })
            
            return response
            
        except Exception as e:
            logger.error(f"Failed to call tool {tool_name} on server {server.name}: {e}")
            raise
    
    async def get_resource(
        self,
        server: BackendServer,
        resource_uri: str
    ) -> Dict[str, Any]:
        """Get a resource from a backend server"""
        try:
            response = await self.make_request(server, "POST", "/", {
                "jsonrpc": "2.0",
                "id": 1,
                "method": "resources/read",
                "params": {
                    "uri": resource_uri
                }
            })
            
            return response
            
        except Exception as e:
            logger.error(f"Failed to get resource {resource_uri} from server {server.name}: {e}")
            raise
    
    async def close_all(self) -> None:
        """Close all HTTP clients"""
        for client in self._clients.values():
            await client.aclose()
        self._clients.clear()
        logger.info("All MCP clients closed")