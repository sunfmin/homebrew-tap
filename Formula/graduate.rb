class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.47"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.47/graduate-0.1.47-macos-universal.tar.gz"
    sha256 "0e18a2b83fd50d656ddb317f5d72bc30fd7181e17601b6fe9fba1b006c36b240"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.47/graduate-0.1.47-linux-arm64.tar.gz"
      sha256 "7a91e5fa1ca88ba0870f17130095257a8e9057a48a8a45c1c33e831bb37804a6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.47/graduate-0.1.47-linux-x86_64.tar.gz"
      sha256 "7e372dc608f6e534be1bf14620c582ad07ac2689773660902c3504dfcbec0ec7"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
