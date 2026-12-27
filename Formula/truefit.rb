# audience: agent
class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  version "0.1.58"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.58/truefit-0.1.58-macos-universal.tar.gz"
    sha256 "c737ea4ae31f99833ba323499bd33219df3f955ef3ea6486e4094526da313022"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.58/truefit-0.1.58-linux-arm64.tar.gz"
      sha256 "6a151dbc85b8c64317321160579390955f30a3eb2977bb33390b92931ce692d3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.58/truefit-0.1.58-linux-x86_64.tar.gz"
      sha256 "6bf9e5f14554afa8ca42bf08d716698e377dc8f9e9d586bf68e476a16c95133e"
    end
  end

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
