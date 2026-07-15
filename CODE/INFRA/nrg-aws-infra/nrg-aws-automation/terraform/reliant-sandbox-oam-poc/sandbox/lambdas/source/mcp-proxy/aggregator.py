import asyncio
import logging
from typing import Dict, List, Optional, Any, Union
from datetime import datetime, timedelta
from config_models import BackendServer
from mcp_client import MCPClient


logger = logging.getLogger(__name__)


class ResourceAggregator:
    """Aggregates resources from multiple MCP servers with intelligent caching"""
    
    def __init__(self, mcp_client: MCPClient):
        self.mcp_client = mcp_client
        self._resource_cache: Dict[str, Any] = {}
        self._tool_cache: Dict[str, Any] = {}
        self._tool_server_mapping: Dict[str, str] = {}
        self._resource_server_mapping: Dict[str, str] = {}
        self._resource_cache_timestamp: Optional[datetime] = None
        self._tool_cache_timestamp: Optional[datetime] = None
        self._cache_ttl = 300  # 5 minutes
        self._mapping_cache_timestamp: Optional[datetime] = None
        self._circuit_breaker: Dict[str, dict] = {}  # Simple circuit breaker state
    
    def clear_cache(self) -> None:
        """Clear all caches"""
        self._resource_cache = {}
        self._tool_cache = {}
        self._tool_server_mapping = {}
        self._resource_server_mapping = {}
        self._resource_cache_timestamp = None
        self._tool_cache_timestamp = None
        self._mapping_cache_timestamp = None
        logger.info("All caches cleared")
    
    async def aggregate_resources(self, servers: List[BackendServer]) -> List[Dict[str, Any]]:
        """Aggregate resources from all enabled backend servers"""
        all_resources = []
        enabled_servers = [server for server in servers if server.enabled]
        
        logger.info(f"Aggregating resources from {len(enabled_servers)} enabled servers")
        
        # Fetch resources from all enabled servers concurrently
        tasks = []
        for server in enabled_servers:
            task = self._fetch_resources_from_server(server)
            tasks.append(task)
        
        results = await asyncio.gather(*tasks, return_exceptions=True)
        
        for i, result in enumerate(results):
            server = enabled_servers[i]
            if isinstance(result, Exception):
                logger.error(f"Failed to fetch resources from server {server.name}: {result}")
                continue
            
            # Add server info to each resource
            for resource in result:
                resource["_server"] = server.name
                resource["_server_url"] = server.url
                all_resources.append(resource)
        
        logger.info(f"Aggregated {len(all_resources)} resources from {len(enabled_servers)} servers")
        return all_resources
    
    async def aggregate_tools(self, servers: List[BackendServer]) -> List[Dict[str, Any]]:
        """Aggregate tools from all enabled backend servers"""
        all_tools = []
        enabled_servers = [server for server in servers if server.enabled]
        
        logger.info(f"Aggregating tools from {len(enabled_servers)} enabled servers")
        
        # Fetch tools from all enabled servers concurrently
        tasks = []
        for server in enabled_servers:
            task = self._fetch_tools_from_server(server)
            tasks.append(task)
        
        results = await asyncio.gather(*tasks, return_exceptions=True)
        
        for i, result in enumerate(results):
            server = enabled_servers[i]
            if isinstance(result, Exception):
                logger.error(f"Failed to fetch tools from server {server.name}: {result}")
                continue
            
            logger.debug(f"Processing {len(result)} tools from server {server.name}")
            
            # Add server info to each tool
            for tool in result:
                logger.debug(f"Processing tool: {tool.get('name', 'unnamed')} from {server.name}")
                tool["_server"] = server.name
                tool["_server_url"] = server.url
                all_tools.append(tool)
        
        logger.info(f"Aggregated {len(all_tools)} tools from {len(enabled_servers)} servers")
        return all_tools
    
    async def find_tool_server(self, tool_name: str, servers: List[BackendServer]) -> Optional[BackendServer]:
        """Find which server provides a specific tool (optimized with caching)"""
        # Check if we need to refresh mappings
        await self._ensure_fresh_mappings(servers)
        
        server_name = self._tool_server_mapping.get(tool_name)
        if not server_name:
            return None
            
        # Find the actual server object
        for server in servers:
            if server.name == server_name and server.enabled:
                return server
        return None
    
    async def find_resource_server(self, resource_uri: str, servers: List[BackendServer]) -> Optional[BackendServer]:
        """Find which server provides a specific resource (optimized with caching)"""
        # Check if we need to refresh mappings
        await self._ensure_fresh_mappings(servers)
        
        server_name = self._resource_server_mapping.get(resource_uri)
        if not server_name:
            return None
            
        # Find the actual server object
        for server in servers:
            if server.name == server_name and server.enabled:
                return server
        return None
    
    async def get_cached_resources(self, servers: List[BackendServer]) -> List[Dict[str, Any]]:
        """Get cached resources if available, otherwise fetch fresh"""
        if self._should_refresh_resource_cache():
            self._resource_cache = {}
            self._resource_cache_timestamp = datetime.now()
            resources = await self.aggregate_resources(servers)
            self._resource_cache = {r["uri"]: r for r in resources if "uri" in r}
            return resources
        
        return list(self._resource_cache.values())
    
    async def get_cached_tools(self, servers: List[BackendServer]) -> List[Dict[str, Any]]:
        """Get cached tools if available, otherwise fetch fresh"""
        if self._should_refresh_tool_cache():
            self._tool_cache = {}
            self._tool_cache_timestamp = datetime.now()
            tools = await self.aggregate_tools(servers)
            self._tool_cache = {t["name"]: t for t in tools if "name" in t}
            return tools
        
        return list(self._tool_cache.values())
    
    def _should_refresh_resource_cache(self) -> bool:
        """Check if resource cache should be refreshed"""
        if self._resource_cache_timestamp is None:
            return True
        
        age = (datetime.now() - self._resource_cache_timestamp).total_seconds()
        return age > self._cache_ttl
    
    def _should_refresh_tool_cache(self) -> bool:
        """Check if tool cache should be refreshed"""
        if self._tool_cache_timestamp is None:
            return True
        
        age = (datetime.now() - self._tool_cache_timestamp).total_seconds()
        return age > self._cache_ttl
    
    async def _ensure_fresh_mappings(self, servers: List[BackendServer]) -> None:
        """Ensure tool and resource mappings are fresh and up-to-date"""
        should_refresh = False
        
        # Check if we need to refresh mappings based on cache age
        if self._mapping_cache_timestamp is None:
            should_refresh = True
        else:
            age = (datetime.now() - self._mapping_cache_timestamp).total_seconds()
            if age > self._cache_ttl:
                should_refresh = True
        
        # Check if we need to refresh because we have empty mappings
        if not self._tool_server_mapping and not self._resource_server_mapping:
            should_refresh = True
        
        if should_refresh:
            logger.debug("Refreshing server mappings...")
            
            # Update tool mappings
            tools = await self.aggregate_tools(servers)
            self._tool_server_mapping = {}
            for tool in tools:
                tool_name = tool.get("name")
                server_name = tool.get("_server")
                if tool_name and server_name:
                    self._tool_server_mapping[tool_name] = server_name
            
            # Update resource mappings
            resources = await self.aggregate_resources(servers)
            self._resource_server_mapping = {}
            for resource in resources:
                resource_uri = resource.get("uri")
                server_name = resource.get("_server")
                if resource_uri and server_name:
                    self._resource_server_mapping[resource_uri] = server_name
            
            self._mapping_cache_timestamp = datetime.now()
            logger.info(f"Updated mappings: {len(self._tool_server_mapping)} tools, {len(self._resource_server_mapping)} resources")
    
    async def _fetch_resources_from_server(self, server: BackendServer) -> List[Dict[str, Any]]:
        """Fetch resources from a single server"""
        try:
            return await self.mcp_client.list_resources(server)
        except Exception as e:
            logger.error(f"Failed to fetch resources from {server.name}: {e}")
            return []
    
    async def _fetch_tools_from_server(self, server: BackendServer) -> List[Dict[str, Any]]:
        """Fetch tools from a single server"""
        try:
            return await self.mcp_client.list_tools(server)
        except Exception as e:
            logger.error(f"Failed to fetch tools from {server.name}: {e}")
            return []
    
    async def get_tool_server_mapping(self, servers: List[BackendServer]) -> Dict[str, str]:
        """Create a mapping of tool names to server names for efficient routing"""
        tool_mapping = {}
        tools = await self.aggregate_tools(servers)
        
        for tool in tools:
            tool_name = tool.get("name")
            server_name = tool.get("_server")
            if tool_name and server_name:
                if tool_name in tool_mapping:
                    logger.warning(f"Tool '{tool_name}' found on multiple servers: {tool_mapping[tool_name]} and {server_name}")
                tool_mapping[tool_name] = server_name
        
        logger.info(f"Created tool-to-server mapping for {len(tool_mapping)} tools")
        return tool_mapping
    
    async def get_resource_server_mapping(self, servers: List[BackendServer]) -> Dict[str, str]:
        """Create a mapping of resource URIs to server names for efficient routing"""
        resource_mapping = {}
        resources = await self.aggregate_resources(servers)
        
        for resource in resources:
            resource_uri = resource.get("uri")
            server_name = resource.get("_server")
            if resource_uri and server_name:
                if resource_uri in resource_mapping:
                    logger.warning(f"Resource '{resource_uri}' found on multiple servers: {resource_mapping[resource_uri]} and {server_name}")
                resource_mapping[resource_uri] = server_name
        
        logger.info(f"Created resource-to-server mapping for {len(resource_mapping)} resources")
        return resource_mapping