class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.65"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.65/graduate-0.1.65-macos-universal.tar.gz"
    sha256 "58790d6ec9f160a26d496ec4337449726dc4c5f4954e955e99ee411dc42c9f3d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.65/graduate-0.1.65-linux-arm64.tar.gz"
      sha256 "768043b892c033ff53c4eff892e435fb168b1d137ed6bb7fe80f8cc34177b1bb"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.65/graduate-0.1.65-linux-x86_64.tar.gz"
      sha256 "7422ab3d81ebacb3bc4c34fa0d96dfa568cda4e4a7882e897f50e5257e5afdf6"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
