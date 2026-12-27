# Man pages for Doom Emacs's documentation lookup (K / SPC c k / SPC c K).
# ~/.config/doom/docs/doc-which picks the page; this module provides them:
#
#   C, C++ (libc)  man-pages (configuration.nix) sections 2, 3
#   C++ (std::)    cppman (cppreference.com)    ~/.cache/cppman, fetched
#                                               on first lookup
#   x86 asm        ttmo-O/x86-manpages          man7/x86-*.7 (Intel SDM)
#   RISC-V asm     riscv/riscv-unified-db       man7/riscv-*.7, built with
#                                               docs/gen-riscv-man.py
#
# The x86, RISC-V and generator sources are flake inputs: update them with
#   nix flake update x86-manpages riscv-unified-db doom-config
{ pkgs, x86-manpages, riscv-unified-db, doom-config, ... }:

let
  x86-man = pkgs.runCommand "x86-manpages" { } ''
    mkdir -p $out/share/man/man7
    cp ${x86-manpages}/man7/x86-*.7 $out/share/man/man7/
  '';

  riscv-man = pkgs.runCommand "riscv-manpages" {
    nativeBuildInputs = [
      (pkgs.python3.withPackages (ps: [ ps.pyyaml ]))
      # the generator stamps each page with `git rev-parse --short HEAD`;
      # a flake input has no .git, so answer with the input's revision
      (pkgs.writeShellScriptBin "git" ''echo ${riscv-unified-db.shortRev or "unknown"}'')
    ];
  } ''
    mkdir -p $out/share/man/man7
    python3 -I ${doom-config}/docs/gen-riscv-man.py ${riscv-unified-db} $out/share/man/man7
  '';

  # cppreference.com resolves to several addresses and Python tries them one
  # by one with no connect timeout, so an unreachable one hangs a lookup for
  # minutes. A timeout makes it move on to the next address.
  cppman = pkgs.cppman.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      substituteInPlace cppman/util.py \
        --replace-fail "urllib.request.urlopen(req, *args, **kwargs)" \
                       "urllib.request.urlopen(req, *args, **{'timeout': 5, **kwargs})"
    '';
  });
in
{
  environment.systemPackages = [
    cppman
    x86-man
    riscv-man
  ];

  # Per-user man directories, searched before the system ones; the trailing
  # ':' keeps man's default search path.
  #   ~/.cache/cppman      pages cppman fetched (via the man3 link below)
  #   ~/.local/share/man   anything installed by hand
  environment.variables.MANPATH = "$HOME/.cache/cppman:$HOME/.local/share/man:";

  # cppman caches pages in ~/.cache/cppman/cppreference.com; man looks for
  # them in man3/. (cppman -m true would make this link, but 0.5.9 fails to.)
  systemd.user.tmpfiles.rules = [
    "d %h/.cache/cppman/cppreference.com - - - -"
    "L %h/.cache/cppman/man3 - - - - cppreference.com"
  ];
}
