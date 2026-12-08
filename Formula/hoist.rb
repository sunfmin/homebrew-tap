class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.62"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.62/hoist-0.1.62-macos-universal.tar.gz"
    sha256 "a0c484449af90577e566fa2940bf68cf2fee701c7525a9e34e52c05b82e4786d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.62/hoist-0.1.62-linux-arm64.tar.gz"
      sha256 "593f802f11cf6e04e09458dac588dbbb26cf5f0f42f6d0079bd2ca698af7aeeb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.62/hoist-0.1.62-linux-x86_64.tar.gz"
      sha256 "24ea844e50634222d43baa3963d0f999e16b0a67b732504f6fa9934c46767dd5"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
