class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.18"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.18/hoist-0.1.18-macos-universal.tar.gz"
    sha256 "3db89aa367046fd832026c3e5011ee813d47f851b5b9567b99cdc8a225b04a7b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.18/hoist-0.1.18-linux-arm64.tar.gz"
      sha256 "cfc7ade9ff5e2ef2cfe23b7ca04db2a5f74994a25cc0221a1f655ee11fda7efd"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.18/hoist-0.1.18-linux-x86_64.tar.gz"
      sha256 "b3ae941f1a4d504ed2ba8a27064585d7ba1525c72cecb1198139bae6f728158b"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
