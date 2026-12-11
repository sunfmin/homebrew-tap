class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.72"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.72/frictionfit-0.1.72-macos-universal.tar.gz"
    sha256 "0a71858b73bd48f6c62ab4c7e319fe614459dd314a572ba96bba4c6cfadb5dda"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.72/frictionfit-0.1.72-linux-arm64.tar.gz"
      sha256 "fe695f6914ee80508bef0701032f0a3baf5d53743a76ab8805e51217808e8ec1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.72/frictionfit-0.1.72-linux-x86_64.tar.gz"
      sha256 "5a2abe0ab39b3c7c37e0bd39c9042b30f72dabf3d56869c58dafdf91ca8ed248"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
