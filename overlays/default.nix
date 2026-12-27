{ inputs }:

[
  (import ./build-fixes.nix)
  (import ./llm-agents.nix inputs)
]
