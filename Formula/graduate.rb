class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.92"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.92/graduate-0.1.92-macos-universal.tar.gz"
    sha256 "7fba358b79dc8a60617dfa9ff1730be4a6bffaff91fe4d0ac809e8bc6fdcaf67"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.92/graduate-0.1.92-linux-arm64.tar.gz"
      sha256 "5f1524ed617327540764bc3256b75291b73d87170660ff6949b85e85d8721222"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.92/graduate-0.1.92-linux-x86_64.tar.gz"
      sha256 "af7d8b1449d2765645390bcb99ba724347edbce2a08c91f60aeb47e92765fe6a"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
