{ pkgs, ... }:

let
  version = "0.6.1";
  src = pkgs.fetchurl {
    url = "https://github.com/amosblomqvist/learnharness/releases/download/v${version}/LearnHarness-${version}-x86_64.AppImage";
    hash = "sha256-uKAz63QhZ3iT2W5JiLMBU/3+T8bw3EVveUcWG7oEG5g=";
  };
  contents = pkgs.appimageTools.extractType2 { pname = "learnharness"; inherit version src; };
  learnharness = pkgs.appimageTools.wrapType2 {
    pname = "learnharness";
    inherit version src;
    extraInstallCommands = ''
      install -Dm444 ${contents}/*.desktop -t $out/share/applications
      substituteInPlace $out/share/applications/*.desktop --replace-fail 'Exec=AppRun' 'Exec=learnharness'
      cp -r ${contents}/usr/share/icons $out/share/icons
    '';
  };
in
{
  home.packages = [ learnharness ];
}
