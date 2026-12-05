class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.17"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.17/graduate-0.1.17-macos-universal.tar.gz"
    sha256 "7326fca73dbb235f7fa9390cb0a6229c9277e96fd55a9c435d5c5a25e6a00340"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.17/graduate-0.1.17-linux-arm64.tar.gz"
      sha256 "3eed70021fade4710debf475e52fe322e708167a10fc76f53633a0d179e35b76"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.17/graduate-0.1.17-linux-x86_64.tar.gz"
      sha256 "07b222e035fc5dc0da4fa9fda3e37201014a76758735daf4b9eb999152344fce"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
