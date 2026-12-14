class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.208/slimfit-0.1.208-macos-universal.tar.gz"
  sha256 "d00a00a7394552ed05d723dbee9c295dc86f08d48159f7b3ff10b63d8e7cb942"
  version "0.1.208"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
