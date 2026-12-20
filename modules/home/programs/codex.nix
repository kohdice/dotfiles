{ ... }:

{
  programs.codex = {
    enable = true;
    package = null; # The llm-agents overlay package is installed in packages.nix.

    # Codex writes device-specific plugin paths and trust decisions into this file.
    mutableSettings = true;
    settings = builtins.fromTOML (builtins.readFile ../../../config/codex/config.toml);
  };
}
