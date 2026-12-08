class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.66"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.66/hoist-0.1.66-macos-universal.tar.gz"
    sha256 "b68c86da832d43a0f865012ca5348039dae7ae8ec982dd9bda36265629b87477"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.66/hoist-0.1.66-linux-arm64.tar.gz"
      sha256 "7ed98884345485956c31cadaab06ce6082654d8f3808347dacbb6a610d585aeb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.66/hoist-0.1.66-linux-x86_64.tar.gz"
      sha256 "cdf4afbb691f2fc4d7af9f6d6c106ac7f13a943526e9a47682de0682bd1f6e97"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
