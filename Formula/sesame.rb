class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.55/sesame-0.1.55-macos-universal.tar.gz"
  sha256 "9754c9647554dd94e552ed45ae5b3eec83c4592d20aae8380b3a27fa9895f6ee"
  version "0.1.55"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
