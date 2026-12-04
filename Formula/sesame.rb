class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.75/sesame-0.1.75-macos-universal.tar.gz"
  sha256 "12f2bb6ad5dee3ff2a6a9d2e12854b719bb3f1c877d4a346f196fd87688917cd"
  version "0.1.75"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
