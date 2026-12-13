class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.90"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.90/frictionfit-0.1.90-macos-universal.tar.gz"
    sha256 "43ddbc74741d93fee054ff02ded3b17bca6686161f9e957b47239c5fffe56e72"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.90/frictionfit-0.1.90-linux-arm64.tar.gz"
      sha256 "c04e7edb46876ab3f9f41e6fda2a1f9ef42fa0c8da320e7c17e194cdc5855a15"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.90/frictionfit-0.1.90-linux-x86_64.tar.gz"
      sha256 "a089a949a945ca8c71abedd8f569263c17bbee45e131a992d681b0f8bcbca02d"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
