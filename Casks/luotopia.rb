cask "luotopia" do
  version "1.4.0.20"
  sha256 "c57d6da6258a450bf2f04c76f7bd449299fe654c23e6a92f3c66c795313ac2f7"

  url "https://github.com/ClosedWHU/Luotopia/releases/download/v1.4.0+20/luotopia-1.4.0-20-macos-arm64.dmg"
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
