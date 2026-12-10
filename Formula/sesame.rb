class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.142/sesame-0.1.142-macos-universal.tar.gz"
  sha256 "cb3f3ec34a7cc62dc45317c2dc3093efa02be355b5718cca60ed88d309d87557"
  version "0.1.142"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
