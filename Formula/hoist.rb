class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.30"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.30/hoist-0.1.30-macos-universal.tar.gz"
    sha256 "d67d4c1d1bfef23690967bcfc3414288cac90d20c1871addceec1d3561714559"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.30/hoist-0.1.30-linux-arm64.tar.gz"
      sha256 "344a546852d557464eabd09bfb0176fa1f0021588f292099d148284e4641e598"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.30/hoist-0.1.30-linux-x86_64.tar.gz"
      sha256 "3acde4d3b8abac0ef2ea47f48e0ff85927f9370838b4c1c0ade76c8fd3212d5b"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
