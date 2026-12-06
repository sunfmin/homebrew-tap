class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.117/slimfit-0.1.117-macos-universal.tar.gz"
  sha256 "ab541077e194a7cac6361d99a2baf4b4a4fffe5fadfa4a614b65c6e07d551ec3"
  version "0.1.117"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
