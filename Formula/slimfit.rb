class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.104/slimfit-0.1.104-macos-universal.tar.gz"
  sha256 "6c13db6f586af5bce3fda6ad2d30a9aa0e746b33afa9e66a7335d7e1b2ab0aeb"
  version "0.1.104"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
