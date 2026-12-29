# audience: agent
class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  version "0.1.60"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.60/truefit-0.1.60-macos-universal.tar.gz"
    sha256 "4ca25bab275ae9285da4580dd6b095f233e6ee3cb6a897ee963ff9d89a73c045"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.60/truefit-0.1.60-linux-arm64.tar.gz"
      sha256 "78e1689b1c46355e0e4ccffa3b5d4d84bb59432d95cbc6a8bdbb6c3b7bb2f7e9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.60/truefit-0.1.60-linux-x86_64.tar.gz"
      sha256 "6d968ff8bbc8284bf1e36e458dc48a98a42ef6f704a2ad8305c94cdb2dfc984f"
    end
  end

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
