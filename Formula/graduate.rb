class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.13"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.13/graduate-0.1.13-macos-universal.tar.gz"
    sha256 "90ff1e99b6b23636076cb7575e9b0e93e03b483feb229e49c88dcc989ccabaf1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.13/graduate-0.1.13-linux-arm64.tar.gz"
      sha256 "339399a48d43694571932474cc5e80913583a1d3b6a5e45f9ad772ef0ddf5461"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.13/graduate-0.1.13-linux-x86_64.tar.gz"
      sha256 "23ab7d1a30b69236810c719e44a0bb197d86467b5fed3c58f6feca3cf15acf06"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
