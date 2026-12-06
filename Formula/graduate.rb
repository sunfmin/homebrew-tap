class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.38"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.38/graduate-0.1.38-macos-universal.tar.gz"
    sha256 "5e7b5eae941c7dfdae6d497e0f8de225895c184969058505f1798c9eb1380480"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.38/graduate-0.1.38-linux-arm64.tar.gz"
      sha256 "f16a3d0d217f062d8c21695818defbd41ee46eb1fad6f841b79eb3f99ed13038"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.38/graduate-0.1.38-linux-x86_64.tar.gz"
      sha256 "770359d049875acb32265342859364f1fb34297ee050e213571b936b5744170d"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
