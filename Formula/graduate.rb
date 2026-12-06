class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.33"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.33/graduate-0.1.33-macos-universal.tar.gz"
    sha256 "c4556a59636a88b27595029e18f3ee06c34ab5233583afd300750f4ad7f31f4d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.33/graduate-0.1.33-linux-arm64.tar.gz"
      sha256 "03044ebcc5a79b73a7807ccfac32cc3241b338507be853fee7b3230aff6ce64d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.33/graduate-0.1.33-linux-x86_64.tar.gz"
      sha256 "ff5eede4336b7451c2cfd9e1abf8dff50065def41a6dd2baa46fc326e5602cee"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
