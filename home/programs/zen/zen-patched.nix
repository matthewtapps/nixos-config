{ pkgs, inputs }:
inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.beta-unwrapped.overrideAttrs (old: {
  nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [
    pkgs.unzip
    pkgs.zip
  ];
  postInstall = (old.postInstall or "") + ''
    omni=$(echo $out/lib/zen-bin-*/browser/omni.ja)
    work=$(mktemp -d)
    unzip -q "$omni" -d "$work" || [ $? -le 2 ]
    substituteInPlace "$work/chrome/browser/content/browser/zen-components/ZenCompactMode.mjs" \
      --replace-fail \
        '        if (target.hasAttribute("zen-has-hover")) {
              return;' \
        '        if (target.hasAttribute("zen-has-hover")) {
              this.clearFlashTimeout("has-hover" + target.id);
              return;'
    substituteInPlace "$work/chrome/browser/content/browser/navigator-toolbox.js" \
      --replace-fail 'case "zen-tabs-wrapper":' 'case "zen-tabs-wrapper-middle-click-disabled":'
    chmod -R u+w "$(dirname "$omni")"
    rm "$omni"
    (cd "$work" && zip -qr0XD "$omni" .)
  '';
})
