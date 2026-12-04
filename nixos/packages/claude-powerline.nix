{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:

buildNpmPackage rec {
  pname = "claude-powerline";
  version = "1.27.0";

  src = fetchFromGitHub {
    owner = "Owloops";
    repo = "claude-powerline";
    rev = "28deff67a4f380ddb1d4590caa24b854c4f7c5dd";
    hash = "sha256-8c68N6Ty/7E6Vt35EBH0IbtEn9rQ2bxtTrKwZqHHmjs=";
  };

  npmDepsHash = "sha256-D3Z5tb4phZUMPQaXvfYiIWuwaX5YGI8ubgyV7sSJqQk=";

  meta = {
    description = "Vim-style powerline statusline for Claude Code";
    homepage = "https://github.com/Owloops/claude-powerline";
    license = lib.licenses.mit;
    mainProgram = "claude-powerline";
    platforms = lib.platforms.unix;
  };
}
