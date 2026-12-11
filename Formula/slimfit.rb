class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.172/slimfit-0.1.172-macos-universal.tar.gz"
  sha256 "844c45df22511697e541efd5099b4369cf5e30948f12b3688ee9d68f8e0fe6e4"
  version "0.1.172"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
