{ config, pkgs, ... }:
{
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (pkgs.lib.getName pkg) [
      "open-webui"
    ];

  services.open-webui = {
    enable = true;
    host = "127.0.0.1";
    port = 8080;
    environment = {
      OLLAMA_BASE_URL = "http://karsa:11434";
      OPENAI_API_BASE_URLS = "https://api.anthropic.com/v1";
    };
  };
}
