class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.116/slimfit-0.1.116-macos-universal.tar.gz"
  sha256 "f80ab18c5d0061e091a547d27dc28a35ede7d3874eee97b20b85497a497e31ca"
  version "0.1.116"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
