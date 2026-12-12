class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.90"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.90/hoist-0.1.90-macos-universal.tar.gz"
    sha256 "6b6caf44297fdd8ebaa709bc19833251e5a258194ecf7b34c3c6a0ef70e35ee6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.90/hoist-0.1.90-linux-arm64.tar.gz"
      sha256 "ff2aeef2dd35338461785c6878401a3e677f85e780bffa3e6c521e0537684609"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.90/hoist-0.1.90-linux-x86_64.tar.gz"
      sha256 "a87d6e5bd82f34ea66096c673e9eea65cc98216af2f0cc4b8cb9f79a989f2de4"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
