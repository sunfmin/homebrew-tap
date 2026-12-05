class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.95/slimfit-0.1.95-macos-universal.tar.gz"
  sha256 "76f30232d59253041fad23144fcd3040f7a973b8862748976b5f63adbd2898ef"
  version "0.1.95"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
