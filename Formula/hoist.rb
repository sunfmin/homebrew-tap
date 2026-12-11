class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.77"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.77/hoist-0.1.77-macos-universal.tar.gz"
    sha256 "274eabe5c9e532cb2821237f0a45aa2cfec560cfcfb2c6d521c1d68f5c2e2cdd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.77/hoist-0.1.77-linux-arm64.tar.gz"
      sha256 "23cb8999dc320c4441435c27eb1b0e4c1db3c456456a15bc8afd41c18940f0b1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.77/hoist-0.1.77-linux-x86_64.tar.gz"
      sha256 "48c922e53760bb9c17aef5278d447a3aed2e62db6fad61789dd25cd2c53687cc"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
