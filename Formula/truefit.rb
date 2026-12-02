class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.26/truefit-0.1.26-macos-universal.tar.gz"
  sha256 "2a4fc01825e50afecb5e68a279dd0926fad3131f7512095c541716898a85e80e"
  version "0.1.26"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
