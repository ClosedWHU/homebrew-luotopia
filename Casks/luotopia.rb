cask "luotopia" do
  version "1.8.1.25"
  sha256 "716d1d906670848b0e839403b8cf1ecb52364659671aeafb8d41d30fe8577639"

  url "https://github.com/ClosedWHU/Luotopia/releases/download/v1.8.1+25/luotopia-1.8.1-25-macos-arm64.dmg"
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
