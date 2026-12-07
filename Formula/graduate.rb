class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.52"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.52/graduate-0.1.52-macos-universal.tar.gz"
    sha256 "f42bd1204d8172cdf4e4ce33deb2952879e0e1402d02d76409c2ea4992e813c3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.52/graduate-0.1.52-linux-arm64.tar.gz"
      sha256 "ddd27c3f14c169a14c8b3c26442e7f2e70423587a80e148ce6139767581137be"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.52/graduate-0.1.52-linux-x86_64.tar.gz"
      sha256 "6ebfa13701544594e9d8baa307804aafd0b1357858e7b98479c291f4528f1be9"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
