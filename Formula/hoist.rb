class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.78"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.78/hoist-0.1.78-macos-universal.tar.gz"
    sha256 "d491da2d894e0b7a7b54c0110884682c2eb4153fe083b942e4a61a781fb7715a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.78/hoist-0.1.78-linux-arm64.tar.gz"
      sha256 "15e48231a7f9cecae07136ff6d50afdbf1775ba7bd6649924d5a7881c9f91a5e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.78/hoist-0.1.78-linux-x86_64.tar.gz"
      sha256 "6dac870a7cd31fdc60fd757ee2487c3a59b58779e165122ebc2eff0744ccfbe5"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
