class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.11"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.11/graduate-0.1.11-macos-universal.tar.gz"
    sha256 "741491fc276204a6623f03707129a22bc0f26c400c804ab012e84be6de6c45aa"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.11/graduate-0.1.11-linux-arm64.tar.gz"
      sha256 "bda8cc4ee46edcf354397495f3bcb27146ee000362baa6118e46a99362a8fe5d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.11/graduate-0.1.11-linux-x86_64.tar.gz"
      sha256 "2f463e712f3dc6091ac3933d6d518c9d9c54c71cd8317e5143bc303b5002c9fd"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
