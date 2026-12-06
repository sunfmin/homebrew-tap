class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.23"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.23/hoist-0.1.23-macos-universal.tar.gz"
    sha256 "db2b1ce92598b745277728a15855875ceb8f41583dc258aa222d3743298ba5ca"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.23/hoist-0.1.23-linux-arm64.tar.gz"
      sha256 "c481b7e30e54b5539817ea52649471d60b42653aa5b7b871e74e9684f88fb8af"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.23/hoist-0.1.23-linux-x86_64.tar.gz"
      sha256 "3a11f55fbe0642dbe1347648113646a2ac8733905488a65806192425e6def2b4"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
