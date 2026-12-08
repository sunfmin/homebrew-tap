class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.159/slimfit-0.1.159-macos-universal.tar.gz"
  sha256 "1cc50d7bf5a875d88619d7426b735c8ae883f464ed7798d2e0bf2c61c1ad06dd"
  version "0.1.159"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
