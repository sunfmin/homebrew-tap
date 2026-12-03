class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.70/slimfit-0.1.70-macos-universal.tar.gz"
  sha256 "523eed6faa2bc33abb7e6b8d257f61b966960bbb2a96ac910f6daf8267e3fddb"
  version "0.1.70"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
