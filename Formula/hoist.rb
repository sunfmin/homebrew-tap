class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.59"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.59/hoist-0.1.59-macos-universal.tar.gz"
    sha256 "34f02913a344a7ab8cf535d6c6d4ad1f1c20854d579cbe826d5729200b238687"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.59/hoist-0.1.59-linux-arm64.tar.gz"
      sha256 "3552635341c6fccd735f4f56937ac8e387712f0aec97cd2a34e4d1185ed7cc6e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.59/hoist-0.1.59-linux-x86_64.tar.gz"
      sha256 "8f47e5b976433d04d5ea4e196cbc0bc95b5c62f7bf2c879a92cb0f939c56b949"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
