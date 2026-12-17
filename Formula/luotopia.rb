class Luotopia < Formula
  desc "Luotopia campus client for Wuhan University"
  homepage "https://www.whu.sb"
  license "MIT"
  version "1.7.0.23"

  depends_on :linux

  on_linux do
    depends_on "gtk+3"
    depends_on "webkitgtk"
    depends_on "libsecret"
    depends_on "libayatana-appindicator"
    depends_on "util-linux"
    depends_on "xz"

    on_intel do
      url "https://github.com/ClosedWHU/Luotopia/releases/download/v1.7.0+23/luotopia-1.7.0-23-linux-x64.tar.gz"
      sha256 "aa09bb2a9f5daa2d9d17082356da61dc805926a4086b94592989e682b6f46401"
    end
    on_arm do
      url "https://github.com/ClosedWHU/Luotopia/releases/download/v1.7.0+23/luotopia-1.7.0-23-linux-arm64.tar.gz"
      sha256 "72b96f6cf52040db3ddaad6b42fabde71c74745597c9d13d1e70a00851e8e18c"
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
