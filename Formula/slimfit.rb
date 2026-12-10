class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.167/slimfit-0.1.167-macos-universal.tar.gz"
  sha256 "7b6845c54fc204d5e3e69e3864d589f5dc3abadfbd7c2d429b55575ad786f93b"
  version "0.1.167"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
