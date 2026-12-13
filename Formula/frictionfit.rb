class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.95"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.95/frictionfit-0.1.95-macos-universal.tar.gz"
    sha256 "9c230e8b63b914cd38bbd54bf9c07e972597b1f93157a00bb2a3eab1448060ba"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.95/frictionfit-0.1.95-linux-arm64.tar.gz"
      sha256 "53283e3e0746365013da95689b02304b422e4c4ae818b971a2cc2f52cae4d9ad"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.95/frictionfit-0.1.95-linux-x86_64.tar.gz"
      sha256 "04e84cbb4ea5419840388ad236aa9ca5205c537f2d6ca94cb326bb8b89ae1a25"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
