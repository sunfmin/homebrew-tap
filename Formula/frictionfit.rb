class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.31"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.31/frictionfit-0.1.31-macos-universal.tar.gz"
    sha256 "a14fa94d96437cbcd217f99cf971769202fcd52f457cdb28fe4d3e745617dba8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.31/frictionfit-0.1.31-linux-arm64.tar.gz"
      sha256 "5a9e91611693e7bf5f95f74a069c8bbaba4ce5dbe2bbbbce1793f88da8ca26d5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.31/frictionfit-0.1.31-linux-x86_64.tar.gz"
      sha256 "7078638b931d5e2b9955ee3bb40f1145c5a30bdecaffb92b4c82814c33c55759"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
