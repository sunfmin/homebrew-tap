class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.0"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.0/hoist-0.1.0-macos-universal.tar.gz"
    sha256 "6301446c3d07826cb5ecace35873b737bf3b3b7da6b901c60c6ad2c72914a850"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.0/hoist-0.1.0-linux-arm64.tar.gz"
      sha256 "cfcf2c38b8b6ef3f33905b38bf4aee49f8632bf7ea6fe2f56a11b02b393a8687"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.0/hoist-0.1.0-linux-x86_64.tar.gz"
      sha256 "f91b43eebc8e2e080e973db38ce8c42b3cf20e3cd585120afd83b4efb078fd8b"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
