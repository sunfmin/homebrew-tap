class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.39"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.39/frictionfit-0.1.39-macos-universal.tar.gz"
    sha256 "80e36f0cde59ab462ae090b340810b53435d709fcabab3578baa1105fc73a9bf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.39/frictionfit-0.1.39-linux-arm64.tar.gz"
      sha256 "4d06063792cdc1195c1d1604455154775dadda0d6129c5476341390a2618fa6d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.39/frictionfit-0.1.39-linux-x86_64.tar.gz"
      sha256 "e3b152992699e775a5794bfd3cdf95623d4c6198606254686623199fc689ec86"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
