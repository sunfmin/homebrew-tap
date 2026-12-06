class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.31"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.31/hoist-0.1.31-macos-universal.tar.gz"
    sha256 "ae9bb890f51a300c4050978892062809385f32a8105cd468a949432a025306e7"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.31/hoist-0.1.31-linux-arm64.tar.gz"
      sha256 "6af98ca782ab18dc67c2f2f91bc70f1a49035be24dc74fcfa25090a373a05ae3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.31/hoist-0.1.31-linux-x86_64.tar.gz"
      sha256 "5e482c0f62b6b55480046f1d6147c2c35c4933334f1d32fcf644729d1cdf3ef8"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
