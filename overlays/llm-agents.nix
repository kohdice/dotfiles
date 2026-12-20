inputs: final: prev: {
  inherit (inputs.llm-agents.packages.${prev.stdenv.hostPlatform.system})
    agent-browser
    antigravity-cli
    claude-code
    coderabbit-cli
    codex
    ;
}
