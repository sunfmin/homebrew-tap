class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.54"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.54/hoist-0.1.54-macos-universal.tar.gz"
    sha256 "a60e26ceebb2707349cf467f82a57aef8aefd25d72ee74385b7356904c25b9cd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.54/hoist-0.1.54-linux-arm64.tar.gz"
      sha256 "7289994f3079be9453f20b7ee30f907831b62f54b9606aad5d3c99cf7eb00791"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.54/hoist-0.1.54-linux-x86_64.tar.gz"
      sha256 "1e906872155e321cc38f426b9438d5e20ee0015259b9fadc09eae246553742bf"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
