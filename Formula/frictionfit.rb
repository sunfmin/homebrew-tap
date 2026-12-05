class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.8"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.8/frictionfit-0.1.8-macos-universal.tar.gz"
    sha256 "16392285c7ab208d2ebe3ca1ca350d2588c60c20ab761f149fb337c2649c619c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.8/frictionfit-0.1.8-linux-arm64.tar.gz"
      sha256 "31f0e1d1cf280c736c4cb357102a65b816bdf9e012d602d0fcc083018edbc342"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.8/frictionfit-0.1.8-linux-x86_64.tar.gz"
      sha256 "61193888f4c5595a9715062e8aa7acb80f5832cf22f2fb79fdc5801019e4723b"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
