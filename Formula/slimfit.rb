class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.68/slimfit-0.1.68-macos-universal.tar.gz"
  sha256 "d6e70490adf3107d13b0e08b9be5ad10b16ca3afb20ce929f9a86e9312724000"
  version "0.1.68"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
