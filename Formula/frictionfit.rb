class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.85"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.85/frictionfit-0.1.85-macos-universal.tar.gz"
    sha256 "f8831d1fba2c24cd757dd6d0dc70a4ca8c63515a67c636545e36efed45f1c622"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.85/frictionfit-0.1.85-linux-arm64.tar.gz"
      sha256 "5c49b1b55ca5757cad2af8ecb6ac8557b7e86bd8571abe8672f4b91d41ee2ae9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.85/frictionfit-0.1.85-linux-x86_64.tar.gz"
      sha256 "0f48cb8749f524abdacbc5f2a5b06d5888dae076225000f0828697879e6fa833"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
