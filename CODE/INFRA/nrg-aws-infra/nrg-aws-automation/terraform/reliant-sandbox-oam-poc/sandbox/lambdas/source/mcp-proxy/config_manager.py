import json
import logging
import os
from typing import Dict, List, Optional, Any
from pathlib import Path
from config_models import Config, BackendServer


logger = logging.getLogger(__name__)


class ConfigManager:
    """Manages configuration loading and validation"""
    
    def __init__(self, config_path: str = "config.json"):
        self.config_path = Path(config_path) if config_path else None
        self._config: Optional[Config] = None
        self.load_config()
    
    def load_config(self) -> None:
        """Load configuration from environment variable or JSON file"""
        try:
            # First, try to load from environment variable
            env_config = os.getenv("BACKEND_CONFIG_JSON")
            if env_config:
                try:
                    config_data = json.loads(env_config)
                    self._config = Config(**config_data)
                    logger.info("Configuration loaded from BACKEND_CONFIG_JSON environment variable")
                    return
                except (json.JSONDecodeError, ValueError) as e:
                    logger.warning(f"Invalid JSON in BACKEND_CONFIG_JSON environment variable: {e}")
                    logger.info("Falling back to config file...")
            
            # Fall back to file-based configuration
            if self.config_path and self.config_path.exists():
                with open(self.config_path, 'r') as f:
                    config_data = json.load(f)
                self._config = Config(**config_data)
                logger.info(f"Configuration loaded from {self.config_path}")
            else:
                logger.warning(f"Config file {self.config_path} not found, using defaults")
                self._config = Config()
        except Exception as e:
            logger.error(f"Failed to load configuration: {e}")
            self._config = Config()
    
    def reload_config(self) -> None:
        """Reload configuration from file"""
        self.load_config()
        logger.info("Configuration reloaded")
    
    @property
    def config(self) -> Config:
        """Get the current configuration"""
        if self._config is None:
            self.load_config()
        return self._config
    
    def get_enabled_servers(self) -> List[BackendServer]:
        """Get list of enabled backend servers"""
        return [server for server in self.config.backend_servers if server.enabled]
    
    def get_server_by_name(self, name: str) -> Optional[BackendServer]:
        """Get server configuration by name"""
        for server in self.config.backend_servers:
            if server.name == name:
                return server
        return None
    
    def validate_config(self) -> bool:
        """Validate the current configuration"""
        try:
            if not self.config.backend_servers:
                logger.warning("No backend servers configured")
                return False
            
            enabled_servers = self.get_enabled_servers()
            if not enabled_servers:
                logger.error("No enabled backend servers found")
                return False
            
            # Validate server names are unique
            names = [server.name for server in self.config.backend_servers]
            if len(names) != len(set(names)):
                logger.error("Duplicate server names found in configuration")
                return False
            
            # Validate URLs
            for server in self.config.backend_servers:
                try:
                    server.url  # This will trigger the validator
                except ValueError as e:
                    logger.error(f"Invalid URL for server {server.name}: {e}")
                    return False
            
            logger.info(f"Configuration validated: {len(enabled_servers)} enabled servers")
            return True
        
        except Exception as e:
            logger.error(f"Configuration validation failed: {e}")
            return False