class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.49"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.49/graduate-0.1.49-macos-universal.tar.gz"
    sha256 "0be3a4c5b95bd57cc1225adde22bc6b2fd70d3018cd98f10feba88122fe887d6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.49/graduate-0.1.49-linux-arm64.tar.gz"
      sha256 "f6519a1c9ffae4ec1c15fd08b0dd2591c8c7addf885c497810bc99c3be0b9277"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.49/graduate-0.1.49-linux-x86_64.tar.gz"
      sha256 "ce02fc757b3e6a61b589c1f82b00a0221f824d4ab4d92d2263d1defcbc91ac43"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
