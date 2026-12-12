class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.87"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.87/graduate-0.1.87-macos-universal.tar.gz"
    sha256 "6cd2c22ec2ef774e6d51268b6a6d8ff1b4f10c57f54ea90c44a433f40fdf9c20"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.87/graduate-0.1.87-linux-arm64.tar.gz"
      sha256 "22d7acf841db59e4537b9b41944dd7b87b285ec3ea1d8f8095d42b7a60f31647"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.87/graduate-0.1.87-linux-x86_64.tar.gz"
      sha256 "3aa2d0242d702364a6d7725cf04f607469b81d19d341741217a3e4f84aef88d1"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
