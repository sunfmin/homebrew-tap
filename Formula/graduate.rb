class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.5"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.5/graduate-0.1.5-macos-universal.tar.gz"
    sha256 "f2547a8c04b8721da9e2c58493d9c6913eaa3403fb621333b1424ced5bc537b3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.5/graduate-0.1.5-linux-arm64.tar.gz"
      sha256 "4120fc30de909b475c93612671cf6b7e83b47505f370f0a0c6f150c37f733c05"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.5/graduate-0.1.5-linux-x86_64.tar.gz"
      sha256 "4441a2a528a0566aa830345d9e4d46486baf00daca8678cf1c17a4f5e438a0e5"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
