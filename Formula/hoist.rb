class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.28"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.28/hoist-0.1.28-macos-universal.tar.gz"
    sha256 "f681733c3d10289f9f9c09186c2946ef4b0a92508f1b1af66f874564183616ca"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.28/hoist-0.1.28-linux-arm64.tar.gz"
      sha256 "85a785d5fadc00a64edef57f1bf4ac104ccd2a17fc87ab599a3c251b47d448ca"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.28/hoist-0.1.28-linux-x86_64.tar.gz"
      sha256 "d4d75b1c4c73bfe23d9cd82a770fd20eb4d6ec8d069d05bf45f2ceb96d036f47"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
