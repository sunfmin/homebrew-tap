class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.51"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.51/graduate-0.1.51-macos-universal.tar.gz"
    sha256 "00a4386308c4f7f4b5acabc65593d26cb379ab3e65446f52d0f669b54787ebe1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.51/graduate-0.1.51-linux-arm64.tar.gz"
      sha256 "a96d43003d3c0458fcd24da64607e960af15fb16203766176e7d2ea20addb585"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.51/graduate-0.1.51-linux-x86_64.tar.gz"
      sha256 "b0a055810207568492598aa6d622d552b13e7d54b24b20d0c7ff96e08f5b7e4c"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
