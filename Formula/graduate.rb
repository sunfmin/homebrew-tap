class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.18"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.18/graduate-0.1.18-macos-universal.tar.gz"
    sha256 "27172eb14ea87096ea90130bb0b0e21c861d7be49a7a37abcf98cce71689ad7a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.18/graduate-0.1.18-linux-arm64.tar.gz"
      sha256 "fe6c06a70406c6bd579c0af295b470e8f3a6d9707b0d8d81c4fc7bcd68be14dd"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.18/graduate-0.1.18-linux-x86_64.tar.gz"
      sha256 "d02f265fddf09fd2e8e56f2d1a1b25e35694e82433bc228d616068acea566a72"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
