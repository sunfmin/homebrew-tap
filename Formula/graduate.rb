class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.60"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.60/graduate-0.1.60-macos-universal.tar.gz"
    sha256 "e26c99dd61c1db9c20128d3d310639493bb5df0e9b9027c2ea37a19ae70b1ce6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.60/graduate-0.1.60-linux-arm64.tar.gz"
      sha256 "89635ae58dac2a9df26ed07bc9bb35000714153562e81628efe4918eababc3d8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.60/graduate-0.1.60-linux-x86_64.tar.gz"
      sha256 "802a23e669104cf73b739693bb418d5052f4ae22178728b3733a9a67372d4fbe"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
