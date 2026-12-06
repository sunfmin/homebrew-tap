class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.25"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.25/hoist-0.1.25-macos-universal.tar.gz"
    sha256 "65e1248860262d8a80cdd9bb68acbbb0885a94d984b956b05d2d8434b191fb07"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.25/hoist-0.1.25-linux-arm64.tar.gz"
      sha256 "86c0f4fd56aa9adeacaf6d99135d925f39f7660bf9013c71f7dcbea44682fac2"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.25/hoist-0.1.25-linux-x86_64.tar.gz"
      sha256 "3c5b1fa1fe08ca241c4c462935e0b2b3775480c2e29086b3e19bfbc02205a71a"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
