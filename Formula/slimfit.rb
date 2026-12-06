class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.121/slimfit-0.1.121-macos-universal.tar.gz"
  sha256 "89d14f16fe0e6ec1ddbb12cdb1fdfe5fff14673cac0abee6f8261bf72070362c"
  version "0.1.121"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
