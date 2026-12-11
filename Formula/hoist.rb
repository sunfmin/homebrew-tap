class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.80"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.80/hoist-0.1.80-macos-universal.tar.gz"
    sha256 "0c646af52b3b1c338d54bf818abf7a816bdb181470786de46483fd245f6a2999"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.80/hoist-0.1.80-linux-arm64.tar.gz"
      sha256 "83a20027047a879365b915afb2c6161b06cd59ecb598ffa6d41f8853afc4deda"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.80/hoist-0.1.80-linux-x86_64.tar.gz"
      sha256 "7e45214ffb91f0936c50b475fdc88851b4a400e0857c83af08b8c53b755ec425"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
