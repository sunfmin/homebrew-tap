class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.11"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.11/frictionfit-0.1.11-macos-universal.tar.gz"
    sha256 "59bc6b9597dedcba9efe5167bafc873a8b03708cfd653a5fadaed67bd0f582e2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.11/frictionfit-0.1.11-linux-arm64.tar.gz"
      sha256 "04f5d79a8b2e833a3b6a1a1f8d16d531a8c0f79d30560a6a889d52bf513f2c94"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.11/frictionfit-0.1.11-linux-x86_64.tar.gz"
      sha256 "b9e82d124ecb449b2497f5e13511fe0d9d37ce64834d1e6f179348f0fc06c984"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
