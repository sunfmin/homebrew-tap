class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.34"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.34/frictionfit-0.1.34-macos-universal.tar.gz"
    sha256 "1b8e51e2cbdef9a7a5bb59790e4d071cd2b50b45143eae0c9713fe847f2979b8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.34/frictionfit-0.1.34-linux-arm64.tar.gz"
      sha256 "230bd8e3645dc318c0474ba47bf72ef698d0644bfdcb2b17a7c04a24a1af18ab"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.34/frictionfit-0.1.34-linux-x86_64.tar.gz"
      sha256 "f3750e440ebef12d355904cc3e97e7d78041a045f8ae919bce467f5d556d11c1"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
