class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.86"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.86/hoist-0.1.86-macos-universal.tar.gz"
    sha256 "267c37a65df20a159c0f7a818afd5a69c235bf6abfa09778c36972bebd03acde"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.86/hoist-0.1.86-linux-arm64.tar.gz"
      sha256 "940e12516e398630d9aa0dbec1ed69fa4bc007f042ec8934512288d8d0267e20"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.86/hoist-0.1.86-linux-x86_64.tar.gz"
      sha256 "041ea34f9d7793fd649856ec569aa4e11e1d45c08f7be306492fcbfec15f66d2"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
