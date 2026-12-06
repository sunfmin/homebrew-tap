class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.106/sesame-0.1.106-macos-universal.tar.gz"
  sha256 "2b3d1878160863d538e0f8830eb038c5dd455fbea50f50ddba2c1173f88d2f68"
  version "0.1.106"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
