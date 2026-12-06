class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.39"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.39/graduate-0.1.39-macos-universal.tar.gz"
    sha256 "3d9e4cfe199294464f6fa422d37f3b1cbc5bb31bab07a9f0369878d190b01c66"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.39/graduate-0.1.39-linux-arm64.tar.gz"
      sha256 "32cc38681da6f0e02fe2d644e935637c1b1e2ac02ff77afb38cd0cd1e9d0efa6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.39/graduate-0.1.39-linux-x86_64.tar.gz"
      sha256 "be8fd41a82e75e095b460dd367a55020ceb94313ce71e9b7726cc9e139df5595"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
