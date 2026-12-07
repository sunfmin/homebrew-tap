class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.110/sesame-0.1.110-macos-universal.tar.gz"
  sha256 "79f275dba7131670efb670d799e5c3898c93bead102d34752ceabbe5a825b237"
  version "0.1.110"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
