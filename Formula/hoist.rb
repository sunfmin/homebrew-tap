class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.58"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.58/hoist-0.1.58-macos-universal.tar.gz"
    sha256 "74a56592f5b1a66fcb38bf662f5e5f55dacd181e69213ac41bb3bc17c90c83c0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.58/hoist-0.1.58-linux-arm64.tar.gz"
      sha256 "5a816741a26ca47f7c93d21f29e37575e1c19139f2a240ee9a784e863d08e9ca"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.58/hoist-0.1.58-linux-x86_64.tar.gz"
      sha256 "95a818f33572fea1ce1f8838e1450300389b651612aab994373de0bb7690f2fa"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
