class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.90"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.90/graduate-0.1.90-macos-universal.tar.gz"
    sha256 "9e027a1b2ad6165baf7610030f57ab0028e88b1c0aabf266725d0aa5a8e53f33"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.90/graduate-0.1.90-linux-arm64.tar.gz"
      sha256 "5728e84eedb522d63df101414fd2f609ec28c1680c3301d35c19d3012547775b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.90/graduate-0.1.90-linux-x86_64.tar.gz"
      sha256 "e5b80e8421459cc4e314ae7ae21985c3718b161ed5ea5afbfbb012132d805e26"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
