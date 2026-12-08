class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.50"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.50/frictionfit-0.1.50-macos-universal.tar.gz"
    sha256 "acc9681db54c799f665d8a1e92725c061caabfd633fad1f42fb574feb5b66225"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.50/frictionfit-0.1.50-linux-arm64.tar.gz"
      sha256 "c1a01dc8927b285b179baf5547347745c5a4197c73cd254c507e119744e411a8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.50/frictionfit-0.1.50-linux-x86_64.tar.gz"
      sha256 "fe3205dc49cb3a91257961a7e7ffecc5e9f8d443f1cb45a637dae1e03d954345"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
