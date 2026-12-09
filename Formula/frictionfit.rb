class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.63"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.63/frictionfit-0.1.63-macos-universal.tar.gz"
    sha256 "c0155741ee1a93cc35d591504c98f9fd37b46bfa846a5bdbc9f1a4fdb2123f29"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.63/frictionfit-0.1.63-linux-arm64.tar.gz"
      sha256 "6477c20e8daeb893591c5c1c8f463c8cd8e53ab28fda0659c596be27ec8d4821"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.63/frictionfit-0.1.63-linux-x86_64.tar.gz"
      sha256 "67e26eec0126e41d8b0619629ddedd0748019fc24bef8186020a910cb814f3f3"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
