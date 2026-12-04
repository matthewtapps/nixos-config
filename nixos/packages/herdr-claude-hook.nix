{
  runCommand,
  herdr,
}:
runCommand "herdr-claude-hook.sh" { } ''
  export HOME="$TMPDIR/home"
  export CLAUDE_CONFIG_DIR="$HOME/.claude"
  mkdir -p "$CLAUDE_CONFIG_DIR"
  ${herdr}/bin/herdr integration install claude
  install -Dm755 "$CLAUDE_CONFIG_DIR/hooks/herdr-agent-state.sh" $out
''
