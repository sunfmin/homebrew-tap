class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.68"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.68/graduate-0.1.68-macos-universal.tar.gz"
    sha256 "00a2a856b881a229ba09a9f287eead59fd08be89b497e13fb93135e38242d2cf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.68/graduate-0.1.68-linux-arm64.tar.gz"
      sha256 "e3abd2685e67aeb7d92ff05a11f60a7ff926245b3d8d3abda7876c704ead0ae6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.68/graduate-0.1.68-linux-x86_64.tar.gz"
      sha256 "dc444642fb868e66238695aa9ee8fccd3b951737dd375e6655e513b614d677d6"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
