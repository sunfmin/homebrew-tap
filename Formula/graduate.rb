class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.19"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.19/graduate-0.1.19-macos-universal.tar.gz"
    sha256 "44f4efe82bb2394f4d2ebbaae9402f2e59382293721d648696bbe90ca3e13b6a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.19/graduate-0.1.19-linux-arm64.tar.gz"
      sha256 "585d37384f5144ed22119f8dcb5219ac64dfa655b3418ebe3c2e061c6bc3d8c7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.19/graduate-0.1.19-linux-x86_64.tar.gz"
      sha256 "874f0f45db241ead614ba22c1fd6bf855228be792bda43619d4f528d8ee73182"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
