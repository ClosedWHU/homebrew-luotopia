class Luotopia < Formula
  desc "Luotopia campus client for Wuhan University"
  homepage "https://www.whu.sb"
  license "MIT"
  version "1.4.0.20"

  depends_on :linux

  on_linux do
    depends_on "gtk+3"
    depends_on "webkitgtk"
    depends_on "libsecret"
    depends_on "libayatana-appindicator"
    depends_on "util-linux"
    depends_on "xz"

    on_intel do
      url "https://github.com/ClosedWHU/Luotopia/releases/download/v1.4.0+20/luotopia-1.4.0-20-linux-x64.tar.gz"
      sha256 "f80cb5ab10ca160f70eb88e87d44e1dddd95ffc7af1667f7d1e59eeead8fe0b1"
    end
    on_arm do
      url "https://github.com/ClosedWHU/Luotopia/releases/download/v1.4.0+20/luotopia-1.4.0-20-linux-arm64.tar.gz"
      sha256 "466dd6fec1e33a20c61e49d66ebf0ec33fb5cadbd05e0d0671c81a6b4c91d1ba"
    end
  end

  def install
    libexec.install Dir["luotopia/*"]
    (bin/"luotopia").write_exec_script libexec/"luotopia"
    share.install "luotopia/data/flutter_assets/assets/icon/icon.png" => "luotopia-icon.png"
  end

  def caveats
    <<~EOS
      Linux portable build from the ClosedWHU/Luotopia releases.
      Requires a GTK3 + WebKitGTK 4.1 session (Wayland or X11).
    EOS
  end
end
