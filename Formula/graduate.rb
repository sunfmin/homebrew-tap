class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.75"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.75/graduate-0.1.75-macos-universal.tar.gz"
    sha256 "ce141f924b4320b68ac2846f255eb039206402414ab45c9d7e9d48e1e974aa84"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.75/graduate-0.1.75-linux-arm64.tar.gz"
      sha256 "cc66398e4a4e08129d19cce198a8a6fde89a299755e3a343c7fdff58432767d2"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.75/graduate-0.1.75-linux-x86_64.tar.gz"
      sha256 "10e6231d01005e99d5cba1f910cefd5c5e6a44105f8dc29fa68eebe2743a6496"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
