class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.77"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.77/frictionfit-0.1.77-macos-universal.tar.gz"
    sha256 "0034deaf485fbf9646ef7f7a1d9f243f30bd30c4c3d81d3c5b7e20436ee24aaa"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.77/frictionfit-0.1.77-linux-arm64.tar.gz"
      sha256 "86989eb68b2d5bf0f44d47a4a7a4d29e6729bd51bcf1cd5bc8f5a37445121d32"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.77/frictionfit-0.1.77-linux-x86_64.tar.gz"
      sha256 "c04a06b70035dd513a1deb5e26890a9af1c08faf07890b0685549aa95a646ea3"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
