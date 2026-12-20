{ pkgs, ... }:

let
  # nixpkgs pins leangz 0.1.19, but Lean 4.35 writes output descriptors
  # (IR, IR_SIG, LTAR, MODULE) into Mathlib cache traces that only
  # leangz >= 0.1.20 understands, so `lake exe cache get` fails with
  # "bad .ltar file". Lean 4.35.0 itself bundles leantar v0.1.20.
  # TODO: Remove this override once nixpkgs bumps leangz to >= 0.1.20.
  leangz = pkgs.leangz.overrideAttrs (old: {
    version = "0.1.21";
    src = pkgs.fetchFromGitHub {
      owner = "digama0";
      repo = "leangz";
      tag = "v0.1.21";
      hash = "sha256-EBQP+ilCZsVdv92Gx5c4NKpF4XBlFhFSUx3BjEd52Ik=";
    };
    cargoHash = "sha256-axSsZ1T1VNd7liTeVIYj2DICOo49CDV5821vcXqmw0Y=";
  });
in
{
  home.packages = [
    (pkgs.lean4.override { inherit leangz; })
  ];
}
