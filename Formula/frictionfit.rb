class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.20"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.20/frictionfit-0.1.20-macos-universal.tar.gz"
    sha256 "58229fafc3bceef81f585454ecd73143b0af6c61aeaa333c90ac502f376a2f02"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.20/frictionfit-0.1.20-linux-arm64.tar.gz"
      sha256 "08d7434fd52287ee6eba67fc76613cb3511856eeeada1f303016fceb86afb756"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.20/frictionfit-0.1.20-linux-x86_64.tar.gz"
      sha256 "cca26a83c56672c80b5335dd32529aaacc95bbc94449aca9caeaa8c6b9d54c92"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
