class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.160/slimfit-0.1.160-macos-universal.tar.gz"
  sha256 "c0f8d918d839c2ed3fb4538d953ded27a664a859b8b5b76a4499ba532904f076"
  version "0.1.160"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
