class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.14"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.14/hoist-0.1.14-macos-universal.tar.gz"
    sha256 "4f64e33cf33e42d6d5739280129b889c0be164d913131310353d654f63c8ab2f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.14/hoist-0.1.14-linux-arm64.tar.gz"
      sha256 "ad79b0c4edbbbe99839536e78747b133ffc91667d98854fcce692cfd272bfa12"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.14/hoist-0.1.14-linux-x86_64.tar.gz"
      sha256 "94a1fc14cf05dbe83eda70d026fdeacddfc0eebe91404af60418cce10885cec5"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
