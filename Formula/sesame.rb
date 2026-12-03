class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.68/sesame-0.1.68-macos-universal.tar.gz"
  sha256 "a173da477fe92ba8dc9122c19f5c0cda97350025fc90e3b733d26a99457cfe6f"
  version "0.1.68"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
