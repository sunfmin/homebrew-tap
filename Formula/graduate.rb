class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.79"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.79/graduate-0.1.79-macos-universal.tar.gz"
    sha256 "f24956cdacdb6fbb2ddcf564e921e9f626737531da2c0eaad641935b8312ba31"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.79/graduate-0.1.79-linux-arm64.tar.gz"
      sha256 "80737d7e9b4a1db85c5c4a642a279a1116cf804adf4d5fceccd45a37dd6e3b2c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.79/graduate-0.1.79-linux-x86_64.tar.gz"
      sha256 "7a64cf7d990935da6ce86dbc9dbfd833276f6499f963e2d734fe30b6faa1608a"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
