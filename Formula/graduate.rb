class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.48"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.48/graduate-0.1.48-macos-universal.tar.gz"
    sha256 "0311dc1036e618b79ee663444ceb4e497008d9cbb3005f034d5a5fcc268f1bed"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.48/graduate-0.1.48-linux-arm64.tar.gz"
      sha256 "127df0f2045bea0deadd87d14bc1322cde0b1366cbdc665b2725fed3e6029d82"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.48/graduate-0.1.48-linux-x86_64.tar.gz"
      sha256 "c7a713ce48801d8316c40274506b86b583d67a797ab36668159ac7babd540b6d"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
