class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.6"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.6/graduate-0.1.6-macos-universal.tar.gz"
    sha256 "065c9f6b4a09e4123aaf7bfe2c217819fac7ed1f8dfa72aff1cde6d48a1ad29b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.6/graduate-0.1.6-linux-arm64.tar.gz"
      sha256 "ca4c33577696c20b5cd37559d67bd64ed03a6d9b46b5e0b8ee05ddb0b430a7df"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.6/graduate-0.1.6-linux-x86_64.tar.gz"
      sha256 "7ba6c45aa30c9cc337e961ac1932caa318bbea474d6ab345ec820f09bd8f8e0c"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
