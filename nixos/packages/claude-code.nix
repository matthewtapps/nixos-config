{
  claude-code,
  nodejs,
  python3,
  makeBinaryWrapper,
  lib,
}:
claude-code.overrideAttrs (old: {
  nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ makeBinaryWrapper ];
  postInstall = (old.postInstall or "") + ''
    wrapProgram $out/bin/claude \
      --prefix PATH : ${
        lib.makeBinPath [
          nodejs
          python3
        ]
      }
  '';
})
