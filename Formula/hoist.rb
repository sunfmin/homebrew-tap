class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.11"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.11/hoist-0.1.11-macos-universal.tar.gz"
    sha256 "7e9f76ea0b60a4207d7b017b2d24d7d8850af8159913997466ad8b567a383082"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.11/hoist-0.1.11-linux-arm64.tar.gz"
      sha256 "41719f30d2e545939d7964b26a2aba0157e05604eab55e79cd5ebced316565be"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.11/hoist-0.1.11-linux-x86_64.tar.gz"
      sha256 "4befea7eb613349d5f3f0eb6c3063339b9c3ece4bd8cc20e2f2f3b37163ad2f7"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
