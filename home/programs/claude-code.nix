{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
let
  ahvi = import ../../nixos/packages/claude-ahvi.nix { inherit pkgs; };
  claude-code = ahvi.claude-code;
  claude-powerline = pkgs.callPackage ../../nixos/packages/claude-powerline.nix { };

  claudeWrapped = ahvi.mkWrapper {
    name = "claude";
    apiUrl = defaultEndpoints.api;
  };

  home = config.home.homeDirectory;
  pluginsDir = "${home}/.claude/plugins";

  herdrClaudeHook = pkgs.callPackage ../../nixos/packages/herdr-claude-hook.nix {
    herdr = inputs.herdr.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };

  mkHerdrHook = dir: {
    matcher = "*";
    hooks = [
      {
        type = "command";
        timeout = 10;
        command = "PATH=${pkgs.python3}/bin:$PATH ${pkgs.bash}/bin/bash '${dir}/hooks/herdr-agent-state.sh' session";
      }
    ];
  };

  ahviHost = "192.168.0.170";

  endpoints = ahvi.mkEndpoints ahviHost;
  personalEndpoints = endpoints.personal;

  ahviBin = "${home}/dev/ahvi/main/dist/ahvi";

  mkEnv = endpoints: {
    CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC = "1";
    CLAUDE_CODE_ENABLE_TELEMETRY = "1";
    CLAUDE_CODE_ENHANCED_TELEMETRY_BETA = "1";
    OTEL_LOGS_EXPORTER = "otlp";
    OTEL_TRACES_EXPORTER = "otlp";
    OTEL_METRICS_EXPORTER = "none";
    OTEL_EXPORTER_OTLP_PROTOCOL = "http/json";
    OTEL_EXPORTER_OTLP_ENDPOINT = endpoints.otlp;
    OTEL_LOG_TOOL_DETAILS = "1";
    OTEL_LOG_TOOL_CONTENT = "1";
    OTEL_LOG_USER_PROMPTS = "1";
    OTEL_LOG_RAW_API_BODIES = "1";
    OTEL_LOGS_EXPORT_INTERVAL = "2000";
    AHVI_OTLP_ENDPOINT = endpoints.otlp;
    AHVI_API_ENDPOINT = endpoints.api;
    AHVI_REDACT_SESSION_NAME = "0";
  };

  mkStatuslineCmd =
    dir:
    "${ahviBin} statusline -- ${claude-powerline}/bin/claude-powerline --config ${dir}/claude-powerline.json";

  marketplaces = {
    claude-powerline = {
      src = pkgs.fetchFromGitHub {
        owner = "Owloops";
        repo = "claude-powerline";
        rev = "28deff67a4f380ddb1d4590caa24b854c4f7c5dd";
        sha256 = "sha256-8c68N6Ty/7E6Vt35EBH0IbtEn9rQ2bxtTrKwZqHHmjs=";
      };
      source = {
        source = "github";
        repo = "Owloops/claude-powerline";
      };
    };
    superpowers-dev = {
      src = pkgs.fetchFromGitHub {
        owner = "obra";
        repo = "superpowers";
        rev = "5bf4e78011075bcfc0dc295f0724994cd123ee71";
        sha256 = "08qk0qwwk5w0hwfdjg0gcad6ddl569l4d1awhqjic01j6j38j1xf";
      };
      source = {
        source = "github";
        repo = "obra/superpowers";
      };
    };
    ponytail = {
      src = pkgs.fetchFromGitHub {
        owner = "DietrichGebert";
        repo = "ponytail";
        rev = "e3ba2aa6f1e6f0bc4d69eb09c9f0d0a93af56156";
        sha256 = "01386kw1kg1wpgjmyzc9154b8v4hf8s10iv5bm0lbiwqnigbji1w";
      };
      source = {
        source = "github";
        repo = "DietrichGebert/ponytail";
      };
    };
  };

  staleSkills = [
    "ask-matt"
    "code-review"
    "codebase-design"
    "diagnosing-bugs"
    "domain-modeling"
    "edit-article"
    "grill-me"
    "grill-with-docs"
    "grilling"
    "handoff"
    "implement"
    "improve-codebase-architecture"
    "ponytail"
    "prototype"
    "research"
    "resolving-merge-conflicts"
    "review-code-comments"
    "review-documentation"
    "review-merge-request"
    "setup-matt-pocock-skills"
    "tdd"
    "teach"
    "to-spec"
    "to-tickets"
    "triage"
    "wayfinder"
    "writing-great-skills"
  ];

  blockDangerousGit = pkgs.writeShellApplication {
    name = "block-dangerous-git";
    runtimeInputs = [ pkgs.jq pkgs.gnugrep ];
    text = ''
      INPUT=$(cat)
      COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command')

      DANGEROUS_PATTERNS=(
        "git push"
        "git reset --hard"
        "git clean -fd"
        "git clean -f"
        "git branch -D"
        "git checkout \."
        "git restore \."
        "push --force"
        "reset --hard"
      )

      for pattern in "''${DANGEROUS_PATTERNS[@]}"; do
        if echo "$COMMAND" | grep -qE "$pattern"; then
          echo "BLOCKED: '$COMMAND' matches dangerous pattern '$pattern'. The user has prevented you from doing this." >&2
          exit 2
        fi
      done

      exit 0
    '';
  };

  blockInfraWrites = pkgs.writeShellApplication {
    name = "block-infra-writes";
    runtimeInputs = [
      pkgs.jq
      pkgs.gnugrep
    ];
    text = ''
      INPUT=$(cat)
      COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command')

      WRITES='\b(apply|destroy)\b|\bstate[[:space:]]+(rm|mv|push|replace-provider)\b'

      if echo "$COMMAND" | grep -qE "\b(tofu|terraform)\b.*($WRITES)"; then
        echo "BLOCKED: '$COMMAND' writes infrastructure. The user runs applies themselves; plan, validate and fmt are fine." >&2
        exit 2
      fi

      exit 0
    '';
  };

  ts = "2026-06-15T00:00:00.000Z";

  pluginCaches = [
    {
      mp = "claude-powerline";
      plugin = "claude-powerline";
      version = "1.0.0";
      sha = "28deff67a4f380ddb1d4590caa24b854c4f7c5dd";
      src = "${marketplaces.claude-powerline.src}/plugin";
    }
    {
      mp = "superpowers-dev";
      plugin = "superpowers";
      version = "6.4.1";
      sha = "5bf4e78011075bcfc0dc295f0724994cd123ee71";
      src = "${marketplaces.superpowers-dev.src}";
    }
    {
      mp = "ponytail";
      plugin = "ponytail";
      version = "4.10.0";
      sha = "e3ba2aa6f1e6f0bc4d69eb09c9f0d0a93af56156";
      src = "${marketplaces.ponytail.src}";
    }
  ];

  knownMarketplaces = lib.mapAttrs (name: m: {
    inherit (m) source;
    installLocation = "${pluginsDir}/marketplaces/${name}";
    lastUpdated = ts;
  }) marketplaces;

  installedPlugins = {
    version = 2;
    plugins = builtins.listToAttrs (
      map (p: {
        name = "${p.plugin}@${p.mp}";
        value = [
          {
            scope = "user";
            installPath = "${pluginsDir}/cache/${p.mp}/${p.plugin}/${p.version}";
            version = p.version;
            installedAt = ts;
            lastUpdated = ts;
            gitCommitSha = p.sha;
          }
        ];
      }) pluginCaches
    );
  };

  ahviHooks = {
    SessionStart = [
      { hooks = [ { type = "command"; command = "${ahviBin} inventory"; } ]; }
      { hooks = [ { type = "command"; command = "${ahviBin} churn"; } ]; }
    ];
  };

  mkSettings =
    { endpoints, dir }:
    {
      model = "opus";
      tui = "fullscreen";
      verbose = false;
      editorMode = "normal";
      outputStyle = "AGSM";
      disableArtifact = true;
      includeCoAuthoredBy = false;
      permissions = {
        defaultMode = "auto";
      };
      env = mkEnv endpoints;
      statusLine = {
        type = "command";
        command = mkStatuslineCmd dir;
      };
      hooks = ahviHooks // {
        SessionStart = ahviHooks.SessionStart ++ [ (mkHerdrHook dir) ];
        PreToolUse = [
          {
            matcher = "Bash";
            hooks = [
              {
                type = "command";
                command = "${blockDangerousGit}/bin/block-dangerous-git";
              }
              {
                type = "command";
                command = "${blockInfraWrites}/bin/block-infra-writes";
              }
            ];
          }
        ];
      };
      enabledPlugins = builtins.listToAttrs (
        map (p: {
          name = "${p.plugin}@${p.mp}";
          value = true;
        }) pluginCaches
      );
      extraKnownMarketplaces = lib.mapAttrs (_: m: { inherit (m) source; }) marketplaces;
      skipAutoPermissionPrompt = true;
    };

  defaultEndpoints = personalEndpoints;
  defaultSettingsJson = pkgs.writeText "claude-settings.json" (
    builtins.toJSON (mkSettings {
      endpoints = defaultEndpoints;
      dir = "${home}/.claude";
    })
  );
  standards = {
    slop = ./claude-slop-rules.md;
    comment = ./claude-comment-rules.md;
  };

  installedPluginsJson = pkgs.writeText "installed_plugins.json" (builtins.toJSON installedPlugins);
  knownMarketplacesJson = pkgs.writeText "known_marketplaces.json" (builtins.toJSON knownMarketplaces);

  cp = "${pkgs.coreutils}/bin/cp";
  install = "${pkgs.coreutils}/bin/install";

  marketplaceCmds = lib.concatStringsSep "\n" (
    lib.mapAttrsToList (
      name: m: ''install_tree ${m.src} "$root/plugins/marketplaces/${name}"''
    ) marketplaces
  );

  cacheCmds = lib.concatStringsSep "\n" (
    map (
      p: ''install_tree ${p.src} "$root/plugins/cache/${p.mp}/${p.plugin}/${p.version}"''
    ) pluginCaches
  );

  staleSkillCmds = lib.concatStringsSep "\n" (
    map (name: ''$DRY_RUN_CMD rm -rf $VERBOSE_ARG "$root/skills/${name}"'') staleSkills
  );
in
{
  home.packages = [
    claudeWrapped
    claude-powerline
    pkgs.ast-grep
  ];

  home.activation.claudeCode = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    root="${home}/.claude"
    $DRY_RUN_CMD mkdir -p $VERBOSE_ARG "$root/plugins/marketplaces" "$root/plugins/cache" "$root/skills"

    install_tree() {
      src="$1"; dest="$2"
      $DRY_RUN_CMD rm -rf "$dest"
      $DRY_RUN_CMD mkdir -p "$(dirname "$dest")"
      $DRY_RUN_CMD ${cp} -rT --no-preserve=ownership "$src" "$dest"
      $DRY_RUN_CMD chmod -R u+w "$dest"
    }

    ${marketplaceCmds}
    ${cacheCmds}
    ${staleSkillCmds}

    $DRY_RUN_CMD ${install} -m644 ${installedPluginsJson} "$root/plugins/installed_plugins.json"
    $DRY_RUN_CMD ${install} -m644 ${knownMarketplacesJson} "$root/plugins/known_marketplaces.json"
    $DRY_RUN_CMD ${install} -m644 ${defaultSettingsJson} "$root/settings.json"
    $DRY_RUN_CMD ${install} -m644 ${./claude-powerline.json} "$root/claude-powerline.json"
    $DRY_RUN_CMD ${install} -m644 ${./claude-user-memory.md} "$root/CLAUDE.md"
    $DRY_RUN_CMD ${install} -Dm644 ${standards.slop} "$root/standards/slop-rules.md"
    $DRY_RUN_CMD ${install} -Dm644 ${standards.comment} "$root/standards/comment-rules.md"
    $DRY_RUN_CMD ${install} -Dm755 ${herdrClaudeHook} "$root/hooks/herdr-agent-state.sh"
    $DRY_RUN_CMD ${install} -Dm644 ${./claude-agsm-style.md} "$root/output-styles/agsm.md"
  '';
}
