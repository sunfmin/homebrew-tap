class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.80"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.80/graduate-0.1.80-macos-universal.tar.gz"
    sha256 "47e95eec216c42823ecb46cea3939065d7115822eb3f536541f1cd36d954b188"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.80/graduate-0.1.80-linux-arm64.tar.gz"
      sha256 "3ca502dcee14bf49cbb79011a95e8af7f84501047b1b8e66e555ad56d4cc9bdd"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.80/graduate-0.1.80-linux-x86_64.tar.gz"
      sha256 "996dd656751d57a8a12ca892fee385017396a7ab57cf43e4342ac7c17bf5e8c5"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
