class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.33"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.33/hoist-0.1.33-macos-universal.tar.gz"
    sha256 "751870e8c7ce7d1a4d9305fd3677200e325d32dc7e5940b9aea8feb1b3a78b72"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.33/hoist-0.1.33-linux-arm64.tar.gz"
      sha256 "e79bf9d386451ce61ebfb167d20d5138a59859d565c7b4190fd445bb1c83bc76"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.33/hoist-0.1.33-linux-x86_64.tar.gz"
      sha256 "5dec4fe0e5042c73da3d980e29372a45d18ac1ada39e5778e86641ddb93403f2"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
