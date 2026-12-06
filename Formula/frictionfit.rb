class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.22"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.22/frictionfit-0.1.22-macos-universal.tar.gz"
    sha256 "1775ab214078eea77a72257101d0c0ff108627cfdbbdad00d998e8b56bbf3bee"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.22/frictionfit-0.1.22-linux-arm64.tar.gz"
      sha256 "b1e6e9583c0588faef782319895d0a47bebe3e777e9de24c089b8cb2bf3a8788"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.22/frictionfit-0.1.22-linux-x86_64.tar.gz"
      sha256 "b8ddadb04c756611f4052176a56740df440e61d4984658f272c27c2d07922cea"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
