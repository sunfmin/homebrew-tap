class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.12"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.12/hoist-0.1.12-macos-universal.tar.gz"
    sha256 "0b43cc6b079322eb16774c3f88588536f5645ea3648f0e62d33c9e84865fcf7a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.12/hoist-0.1.12-linux-arm64.tar.gz"
      sha256 "5c46b1562cd7753568209915ed489e53d67fb961960360dfdf2c89c642b5e153"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.12/hoist-0.1.12-linux-x86_64.tar.gz"
      sha256 "f4fbed90227384b52ad840fe044566884f025569c9642c5b30303fd3a7bf4397"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
