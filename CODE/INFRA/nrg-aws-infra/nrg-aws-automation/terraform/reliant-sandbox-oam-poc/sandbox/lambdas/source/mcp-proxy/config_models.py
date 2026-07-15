from typing import Dict, List, Optional, Any
from pydantic import BaseModel, Field, validator
from pydantic_settings import BaseSettings
import re


class BackendServer(BaseModel):
    """Configuration for a backend MCP server"""
    name: str = Field(..., description="Unique name for the backend server")
    url: str = Field(..., description="Base URL of the backend MCP server")
    enabled: bool = Field(default=True, description="Whether this server is enabled")
    timeout: int = Field(default=30, description="Request timeout in seconds")
    headers: Dict[str, str] = Field(default_factory=dict, description="Custom headers to inject")
    
    @validator('url')
    def validate_url(cls, v):
        if not re.match(r'^https?://.+', v):
            raise ValueError('URL must start with http:// or https://')
        return v.rstrip('/')
    
    @validator('timeout')
    def validate_timeout(cls, v):
        if v < 1 or v > 300:
            raise ValueError('Timeout must be between 1 and 300 seconds')
        return v


class ProxyConfig(BaseModel):
    """Main proxy configuration"""
    host: str = Field(default="localhost", description="Proxy server host")
    port: int = Field(default=8080, description="Proxy server port")
    debug: bool = Field(default=False, description="Debug mode")
    log_level: str = Field(default="INFO", description="Log level")


class Config(BaseSettings):
    """Main configuration class"""
    proxy_config: ProxyConfig = Field(default_factory=ProxyConfig)
    backend_servers: List[BackendServer] = Field(default_factory=list)
    
    @validator('backend_servers')
    def validate_unique_names(cls, v):
        names = [server.name for server in v]
        if len(names) != len(set(names)):
            raise ValueError('Backend server names must be unique')
        return v

    class Config:
        env_file = ".env"
        env_file_encoding = "utf-8"