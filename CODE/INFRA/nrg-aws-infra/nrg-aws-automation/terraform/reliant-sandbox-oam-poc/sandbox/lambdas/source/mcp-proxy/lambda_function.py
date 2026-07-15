#!/usr/bin/env python3
"""
MCP Proxy Lambda Function - AWS Lambda version of the MCP proxy server
"""

import json
import logging
import os
import asyncio
from typing import Dict, List, Optional, Any, Union

from config_manager import ConfigManager
from mcp_client import MCPClient
from aggregator import ResourceAggregator

# Configure logging
logger = logging.getLogger(__name__)
if not logger.handlers:
    handler = logging.StreamHandler()
    formatter = logging.Formatter("%(asctime)s - %(name)s - %(levelname)s - %(message)s")
    handler.setFormatter(formatter)
    logger.addHandler(handler)
    logger.setLevel(logging.INFO)

# Global instances for reuse across invocations
_config_manager = None
_mcp_client = None
_aggregator = None


def get_proxy_components():
    """Get or create proxy components (singleton pattern for Lambda)"""
    global _config_manager, _mcp_client, _aggregator
    
    if _config_manager is None:
        _config_manager = ConfigManager()
        _mcp_client = MCPClient()
        _aggregator = ResourceAggregator(_mcp_client)
    
    return _config_manager, _mcp_client, _aggregator


def create_success_response(request_id: Union[str, int, None], result: Dict[str, Any]) -> Dict[str, Any]:
    """Create a JSON-RPC 2.0 success response"""
    return {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json",
            "Access-Control-Allow-Origin": "*",
            "Access-Control-Allow-Headers": "Content-Type, Authorization",
            "Access-Control-Allow-Methods": "POST, OPTIONS"
        },
        "body": json.dumps({
            "jsonrpc": "2.0",
            "id": request_id,
            "result": result
        })
    }


def create_error_response(request_id: Union[str, int, None], code: int, message: str, data: Any = None) -> Dict[str, Any]:
    """Create a JSON-RPC 2.0 error response"""
    error = {
        "code": code,
        "message": message
    }
    if data is not None:
        error["data"] = data
    
    return {
        "statusCode": 200,  # JSON-RPC errors are returned with HTTP 200
        "headers": {
            "Content-Type": "application/json",
            "Access-Control-Allow-Origin": "*",
            "Access-Control-Allow-Headers": "Content-Type, Authorization",
            "Access-Control-Allow-Methods": "POST, OPTIONS"
        },
        "body": json.dumps({
            "jsonrpc": "2.0",
            "id": request_id,
            "error": error
        })
    }


def create_http_error_response(status_code: int, message: str) -> Dict[str, Any]:
    """Create an HTTP error response"""
    return {
        "statusCode": status_code,
        "headers": {
            "Content-Type": "application/json",
            "Access-Control-Allow-Origin": "*",
            "Access-Control-Allow-Headers": "Content-Type, Authorization",
            "Access-Control-Allow-Methods": "POST, OPTIONS"
        },
        "body": json.dumps({"error": message})
    }


async def handle_mcp_method(request_data: Dict[str, Any]) -> Dict[str, Any]:
    """Handle MCP JSON-RPC methods"""
    config_manager, mcp_client, aggregator = get_proxy_components()
    
    method = request_data.get("method")
    params = request_data.get("params", {})
    request_id = request_data.get("id")
    
    logger.info(f"Handling MCP method: {method}")
    
    try:
        if method == "initialize":
            return await handle_initialize(request_id)
        elif method == "resources/list":
            return await handle_list_resources(request_id, config_manager, aggregator)
        elif method == "tools/list":
            return await handle_list_tools(request_id, config_manager, aggregator)
        elif method == "tools/call":
            return await handle_call_tool(request_id, params, config_manager, mcp_client, aggregator)
        elif method == "resources/read":
            return await handle_read_resource(request_id, params, config_manager, mcp_client, aggregator)
        else:
            return create_error_response(
                request_id,
                -32601,
                "Method not found",
                f"Method '{method}' is not supported"
            )
    
    except Exception as e:
        logger.error(f"Error handling method {method}: {e}")
        return create_error_response(
            request_id,
            -32603,
            "Internal error",
            str(e)
        )


async def handle_initialize(request_id: Union[str, int, None]) -> Dict[str, Any]:
    """Handle MCP initialize method"""
    return create_success_response(
        request_id,
        {
            "protocolVersion": "2024-11-05",
            "capabilities": {
                "resources": {"subscribe": False, "listChanged": False},
                "tools": {"listChanged": False},
                "prompts": {"listChanged": False}
            },
            "serverInfo": {
                "name": "MCP Proxy Lambda",
                "version": "1.0.0"
            }
        }
    )


async def handle_list_resources(request_id: Union[str, int, None], config_manager, aggregator) -> Dict[str, Any]:
    """Handle resources/list method"""
    try:
        enabled_servers = config_manager.get_enabled_servers()
        resources = await aggregator.get_cached_resources(enabled_servers)
        
        return create_success_response(
            request_id,
            {"resources": resources}
        )
    
    except Exception as e:
        logger.error(f"Failed to list resources: {e}")
        return create_error_response(
            request_id,
            -32603,
            "Failed to list resources",
            str(e)
        )


async def handle_list_tools(request_id: Union[str, int, None], config_manager, aggregator) -> Dict[str, Any]:
    """Handle tools/list method"""
    try:
        enabled_servers = config_manager.get_enabled_servers()
        tools = await aggregator.get_cached_tools(enabled_servers)
        
        return create_success_response(
            request_id,
            {"tools": tools}
        )
    
    except Exception as e:
        logger.error(f"Failed to list tools: {e}")
        return create_error_response(
            request_id,
            -32603,
            "Failed to list tools",
            str(e)
        )


async def handle_call_tool(request_id: Union[str, int, None], params: Dict[str, Any], config_manager, mcp_client, aggregator) -> Dict[str, Any]:
    """Handle tools/call method"""
    try:
        tool_name = params.get("name")
        arguments = params.get("arguments", {})
        
        if not tool_name:
            return create_error_response(
                request_id,
                -32602,
                "Invalid params",
                "Tool name is required"
            )
        
        # Find the specific server that provides this tool
        enabled_servers = config_manager.get_enabled_servers()
        target_server = await aggregator.find_tool_server(tool_name, enabled_servers)
        
        if not target_server:
            return create_error_response(
                request_id,
                -32601,
                "Tool not found",
                f"Tool '{tool_name}' not found on any enabled server"
            )
        
        logger.info(f"Routing tool '{tool_name}' to server '{target_server.name}'")
        
        # Call tool on the specific target server
        response = await mcp_client.call_tool(target_server, tool_name, arguments)
        
        # Ensure proper response format
        if "error" in response:
            return create_error_response(
                request_id,
                response["error"].get("code", -32603),
                response["error"].get("message", "Tool call failed"),
                response["error"].get("data")
            )
        else:
            return create_success_response(
                request_id,
                response.get("result", {})
            )
    
    except Exception as e:
        logger.error(f"Failed to call tool: {e}")
        return create_error_response(
            request_id,
            -32603,
            "Failed to call tool",
            str(e)
        )


async def handle_read_resource(request_id: Union[str, int, None], params: Dict[str, Any], config_manager, mcp_client, aggregator) -> Dict[str, Any]:
    """Handle resources/read method"""
    try:
        resource_uri = params.get("uri")
        
        if not resource_uri:
            return create_error_response(
                request_id,
                -32602,
                "Invalid params",
                "Resource URI is required"
            )
        
        # Find the specific server that provides this resource
        enabled_servers = config_manager.get_enabled_servers()
        target_server = await aggregator.find_resource_server(resource_uri, enabled_servers)
        
        if not target_server:
            return create_error_response(
                request_id,
                -32601,
                "Resource not found",
                f"Resource '{resource_uri}' not found on any enabled server"
            )
        
        logger.info(f"Routing resource '{resource_uri}' to server '{target_server.name}'")
        
        # Get resource from the specific target server
        response = await mcp_client.get_resource(target_server, resource_uri)
        
        # Ensure proper response format
        if "error" in response:
            return create_error_response(
                request_id,
                response["error"].get("code", -32603),
                response["error"].get("message", "Resource read failed"),
                response["error"].get("data")
            )
        else:
            return create_success_response(
                request_id,
                response.get("result", {})
            )
    
    except Exception as e:
        logger.error(f"Failed to read resource: {e}")
        return create_error_response(
            request_id,
            -32603,
            "Failed to read resource",
            str(e)
        )


def handle_health_check() -> Dict[str, Any]:
    """Handle health check requests"""
    try:
        config_manager, _, _ = get_proxy_components()
        enabled_servers = config_manager.get_enabled_servers()
        
        return {
            "statusCode": 200,
            "headers": {
                "Content-Type": "application/json",
                "Access-Control-Allow-Origin": "*"
            },
            "body": json.dumps({
                "status": "healthy",
                "total_servers": len(enabled_servers),
                "enabled_servers": len(enabled_servers),
                "note": "Health checking is disabled - all enabled servers are considered healthy"
            })
        }
    except Exception as e:
        logger.error(f"Health check failed: {e}")
        return create_http_error_response(500, f"Health check failed: {e}")


def handle_stats() -> Dict[str, Any]:
    """Handle stats requests"""
    try:
        config_manager, _, _ = get_proxy_components()
        enabled_servers = config_manager.get_enabled_servers()
        
        return {
            "statusCode": 200,
            "headers": {
                "Content-Type": "application/json",
                "Access-Control-Allow-Origin": "*"
            },
            "body": json.dumps({
                "servers": {
                    "total": len(enabled_servers),
                    "enabled": len(enabled_servers),
                    "disabled": len(config_manager.config.backend_servers) - len(enabled_servers)
                }
            })
        }
    except Exception as e:
        logger.error(f"Stats request failed: {e}")
        return create_http_error_response(500, f"Stats request failed: {e}")


def lambda_handler(event, context):
    """AWS Lambda handler function"""
    logger.info(f"Received event: {json.dumps(event, default=str)}")
    
    try:
        # Handle CORS preflight requests
        if event.get("httpMethod") == "OPTIONS":
            return {
                "statusCode": 200,
                "headers": {
                    "Access-Control-Allow-Origin": "*",
                    "Access-Control-Allow-Headers": "Content-Type, Authorization",
                    "Access-Control-Allow-Methods": "POST, GET, OPTIONS"
                },
                "body": ""
            }
        
        # Extract path and method
        path = event.get("path", "/")
        method = event.get("httpMethod", "POST")
        
        # Handle health check
        if path == "/health" and method == "GET":
            return handle_health_check()
        
        # Handle stats
        if path == "/stats" and method == "GET":
            return handle_stats()
        
        # Handle reload config
        if path == "/reload-config" and method == "POST":
            try:
                config_manager, _, aggregator = get_proxy_components()
                config_manager.reload_config()
                if not config_manager.validate_config():
                    return create_http_error_response(400, "Invalid configuration")
                
                # Clear caches
                aggregator.clear_cache()
                
                return {
                    "statusCode": 200,
                    "headers": {
                        "Content-Type": "application/json",
                        "Access-Control-Allow-Origin": "*"
                    },
                    "body": json.dumps({"message": "Configuration reloaded successfully"})
                }
            except Exception as e:
                logger.error(f"Failed to reload configuration: {e}")
                return create_http_error_response(500, f"Failed to reload configuration: {e}")
        
        # Main MCP JSON-RPC endpoint
        if method != "POST":
            return create_http_error_response(405, "Method not allowed")
        
        # Parse request body
        body = event.get("body", "")
        if isinstance(body, str):
            try:
                request_data = json.loads(body)
            except json.JSONDecodeError as e:
                return create_http_error_response(400, f"Invalid JSON: {e}")
        else:
            request_data = body
        
        # Validate JSON-RPC format
        if not isinstance(request_data, dict) or "method" not in request_data:
            return create_http_error_response(400, "Invalid JSON-RPC request")
        
        # Initialize configuration and validate
        config_manager, _, _ = get_proxy_components()
        if not config_manager.validate_config():
            return create_http_error_response(500, "Invalid server configuration")
        
        # Handle MCP method asynchronously
        loop = asyncio.new_event_loop()
        asyncio.set_event_loop(loop)
        
        try:
            response = loop.run_until_complete(handle_mcp_method(request_data))
            return response
        finally:
            loop.close()
    
    except Exception as e:
        logger.error(f"Lambda handler error: {e}")
        return create_http_error_response(500, f"Internal server error: {e}")


# For local testing
if __name__ == "__main__":
    # Test event for local development
    test_event = {
        "httpMethod": "POST",
        "path": "/",
        "body": json.dumps({
            "jsonrpc": "2.0",
            "id": 1,
            "method": "initialize",
            "params": {}
        })
    }
    
    result = lambda_handler(test_event, None)
    print(json.dumps(result, indent=2))