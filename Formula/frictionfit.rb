class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.2"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.2/frictionfit-0.1.2-macos-universal.tar.gz"
    sha256 "0ce833e4a85acfa7d6c3151a3e6c307a1d1570b887f19459d039a0214868e2b8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.2/frictionfit-0.1.2-linux-arm64.tar.gz"
      sha256 "757996785a68cdb8054b469edcfda69d720a4be97f1c2d19e057194e021bc9ab"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.2/frictionfit-0.1.2-linux-x86_64.tar.gz"
      sha256 "fa73abac50183f203821d6bf28b25882ee363a4c031f9bf596579b64d5e78c48"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
