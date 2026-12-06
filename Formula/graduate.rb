class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.28"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.28/graduate-0.1.28-macos-universal.tar.gz"
    sha256 "1d88074fd3cd4250f98dcde8c93aa6c6edf36be527585ac0a60706016f64bd50"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.28/graduate-0.1.28-linux-arm64.tar.gz"
      sha256 "be0c266ea2efdc34e04f5da9aba6c0f194da3394021b02bdc5e4c3986c1b4d68"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.28/graduate-0.1.28-linux-x86_64.tar.gz"
      sha256 "2adb11674e88c0c113b1c6c6ce5e14d14ffeb89cec1546023b7138a6cdb796e9"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
