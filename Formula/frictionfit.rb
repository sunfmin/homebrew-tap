class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.30"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.30/frictionfit-0.1.30-macos-universal.tar.gz"
    sha256 "0904387b92af8dcc71a9311c0840dae355fda7bbf9c6e697d605bf7bb5f1ba9d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.30/frictionfit-0.1.30-linux-arm64.tar.gz"
      sha256 "915b465ff4ab82d0acf72ab294ccbaceffb934d648b6dc26d69beba0cbe7ba28"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.30/frictionfit-0.1.30-linux-x86_64.tar.gz"
      sha256 "09754eb97f382f99f7e2e3f6fcf923263615ce673ddbc27e6c69d3d230fb2236"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
