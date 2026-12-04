{ pkgs }:
let
  lib = pkgs.lib;
  claude-code = pkgs.callPackage ./claude-code.nix { };

  mkEndpoints =
    ahviHost:
    let
      mk =
        { otlpPort, apiPort }:
        {
          otlp = "http://${ahviHost}:${toString otlpPort}";
          api = "http://${ahviHost}:${toString apiPort}";
        };
    in
    {
      work = mk {
        otlpPort = 8421;
        apiPort = 8420;
      };
      personal = mk {
        otlpPort = 8431;
        apiPort = 8430;
      };
    };

  mkMcpJson =
    apiUrl:
    pkgs.writeText "ahvi-mcp.json" (
      builtins.toJSON {
        mcpServers.ahvi = {
          type = "http";
          url = "${apiUrl}/mcp";
        };
      }
    );

  mkWrapper =
    {
      name ? "claude",
      apiUrl,
      configSubdir ? null,
    }:
    pkgs.writeShellScriptBin name ''
      ${lib.optionalString (configSubdir != null) ''export CLAUDE_CONFIG_DIR="$HOME/${configSubdir}"''}
      exec ${claude-code}/bin/claude --mcp-config=${mkMcpJson apiUrl} "$@"
    '';
in
{
  inherit
    claude-code
    mkEndpoints
    mkMcpJson
    mkWrapper
    ;
}
