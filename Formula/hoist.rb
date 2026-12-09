class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.68"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.68/hoist-0.1.68-macos-universal.tar.gz"
    sha256 "d185e7d7b8c7fe7bdc4c9ea02e8ac1a0960a23f4f661cc76e1b45470eb5688db"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.68/hoist-0.1.68-linux-arm64.tar.gz"
      sha256 "cafed19030453b7a83af190c83df82d6b9dfe28ef496251fcab0176c27d836e5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.68/hoist-0.1.68-linux-x86_64.tar.gz"
      sha256 "da949a361859a76ffbcc7ec8a636fae9fbe8c9891e1ef89670330c2694baa54c"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
