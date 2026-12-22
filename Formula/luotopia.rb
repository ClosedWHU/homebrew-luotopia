class Luotopia < Formula
  desc "Luotopia campus client for Wuhan University"
  homepage "https://www.whu.sb"
  license "MIT"
  version "1.8.1.25"

  depends_on :linux

  on_linux do
    depends_on "gtk+3"
    depends_on "webkitgtk"
    depends_on "libsecret"
    depends_on "libayatana-appindicator"
    depends_on "util-linux"
    depends_on "xz"

    on_intel do
      url "https://github.com/ClosedWHU/Luotopia/releases/download/v1.8.1+25/luotopia-1.8.1-25-linux-x64.tar.gz"
      sha256 "3d2793b982f68b9bb5806165299360dbbefba36476dd234b1d9b9b6ed74de7ad"
    end
    on_arm do
      url "https://github.com/ClosedWHU/Luotopia/releases/download/v1.8.1+25/luotopia-1.8.1-25-linux-arm64.tar.gz"
      sha256 "f8dc47d88bfae412d75d6ec6cd7a34482d1d360fd931832ce9fa8ff849c423fa"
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
