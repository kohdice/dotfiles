# Workarounds for packages that fail to build at the locked nixpkgs revision.
# Each entry names the condition under which it can be removed.
final: prev:
let
  inherit (prev.stdenv.hostPlatform) isDarwin;
in
{
  # TODO: Remove once nixpkgs builds cmake-lint again. The Python metadata
  # check now also runs for applications and rejects it because its pname
  # differs from the project name (cmakelint).
  cmake-lint = prev.cmake-lint.overridePythonAttrs { dontCheckPythonMetadata = true; };

  # TODO: Remove once gfxstream builds with the default clang on aarch64-darwin.
  # clang 23 turns the IOSurfaceRef pointer mismatches in MacNative.m into
  # errors. podman depends on gfxstream through krunkit.
  gfxstream =
    if isDarwin then
      prev.gfxstream.overrideAttrs (old: {
        env = (old.env or { }) // {
          NIX_CFLAGS_COMPILE = (old.env.NIX_CFLAGS_COMPILE or "") + " -Wno-error=incompatible-pointer-types";
        };
      })
    else
      prev.gfxstream;

  # TODO: Remove once lean4 passes its test suite on aarch64-darwin. 15 Lake
  # tests fail on Hydra at 4.37.1, so the package is absent from the binary
  # cache and would not finish a local build with tests enabled.
  lean4 = if isDarwin then prev.lean4.overrideAttrs { doCheck = false; } else prev.lean4;
}
