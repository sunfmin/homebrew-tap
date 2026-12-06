class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.122/slimfit-0.1.122-macos-universal.tar.gz"
  sha256 "8c75ec7bf1a64ab8c411806826bde4e2fabec05a7423ddd6531ba5cf2eae8571"
  version "0.1.122"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
