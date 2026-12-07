class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.42"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.42/frictionfit-0.1.42-macos-universal.tar.gz"
    sha256 "fd3c85c534037a2bcb3b6d5b174e8e26b24ba7609d5641b9d0d0aab87c662017"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.42/frictionfit-0.1.42-linux-arm64.tar.gz"
      sha256 "8a5ab516b557d5064df9fa719581b8753c862762b17f27d233fc5c5616ea5f0a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.42/frictionfit-0.1.42-linux-x86_64.tar.gz"
      sha256 "660835735c9893330b630faf434842047be82c1d607550e050ac8e0b0c8c0d35"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
