class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.10"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.10/graduate-0.1.10-macos-universal.tar.gz"
    sha256 "154b142e61f5ef78af1421f0f114ff6ddbb5f94e378f077addad9ffd2a2a0edc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.10/graduate-0.1.10-linux-arm64.tar.gz"
      sha256 "588ceae0fc51adbd61d927df1b4b61cee3e4ab97231d2bfa7ac057799384dfe8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.10/graduate-0.1.10-linux-x86_64.tar.gz"
      sha256 "f743b4fc1c47031750635076892f80e01872ecd429ef922ba5f3836aa25d501c"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
