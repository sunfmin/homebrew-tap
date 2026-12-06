class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.26"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.26/graduate-0.1.26-macos-universal.tar.gz"
    sha256 "c1092098e187d481c6da597482e12dc52ba6234ffd10a268d503784c97aae25a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.26/graduate-0.1.26-linux-arm64.tar.gz"
      sha256 "2fa53e78e4a2c6293e21cb718f5af5c464efcda0f751f617a2f0e7fa3be93c38"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.26/graduate-0.1.26-linux-x86_64.tar.gz"
      sha256 "6f28327d01043d8dfc1503717f9f665115fb5de551f479858d0c2b34b1dbc66f"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
