class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.51"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.51/frictionfit-0.1.51-macos-universal.tar.gz"
    sha256 "80e51a59f031ade4217019cbe699fc9d201067f02d17e7209636b27cc632bd70"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.51/frictionfit-0.1.51-linux-arm64.tar.gz"
      sha256 "7f8baeede4d2b417747c2404a1222d4e5a7f48be6826fd42396eeafef48bf1ed"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.51/frictionfit-0.1.51-linux-x86_64.tar.gz"
      sha256 "cc533fb094e0506539c7c2f2ea50818a959dba13a4b18495ba7f16d1d7940cf5"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
