cask "luotopia" do
  version "1.7.0.23"
  sha256 "bcb1363f8f1ebbc5e44939fd3ad748a5329532ab0a2d74822faebbfd3c71d705"

  url "https://github.com/ClosedWHU/Luotopia/releases/download/v1.7.0+23/luotopia-1.7.0-23-macos-arm64.dmg"
  name "Luotopia"
  desc "Luotopia campus client for Wuhan University"
  homepage "https://www.whu.sb"
  license "MIT"

  app "Luotopia.app"

  caveats do
    <<~EOS
      Unsigned, un-notarized build (Apple Silicon only): Gatekeeper will block
      the first launch. Right-click Luotopia.app and choose Open, or run:

        xattr -cr /Applications/Luotopia.app

      Only do this for DMGs you downloaded from the official release page.
    EOS
  end
end
