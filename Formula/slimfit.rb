class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.94/slimfit-0.1.94-macos-universal.tar.gz"
  sha256 "bdacb55c9466653bc3aa31cabea20ea61454072b4ad81b2ff1ff09fc15d31a68"
  version "0.1.94"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
