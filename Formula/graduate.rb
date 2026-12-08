class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.59"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.59/graduate-0.1.59-macos-universal.tar.gz"
    sha256 "634053308c296cdcbc964b6b99622d2530a7ba694df03938a77280d0a68944e2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.59/graduate-0.1.59-linux-arm64.tar.gz"
      sha256 "a4fd61398840c4dd26f683bb40fa894cc5a7ba28c90d7626a7b2f600601916f7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.59/graduate-0.1.59-linux-x86_64.tar.gz"
      sha256 "da4dee49f67ba3161d9be27e3bb97b0f668d5f552d1c7f51b1cbd48847bfe0b0"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
