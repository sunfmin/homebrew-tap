class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.51/rolesmith-0.1.51-macos-universal.tar.gz"
  sha256 "57d1cfb93807153fbc6427a3a48e0d4731253ccdf51ebfabd46b925a4ad35b26"
  version "0.1.51"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
