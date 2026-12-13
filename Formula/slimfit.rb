class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.186/slimfit-0.1.186-macos-universal.tar.gz"
  sha256 "25fa4c221ef139428fee5b77c73db07982cebf4a4b9495923861a543fe50513d"
  version "0.1.186"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
