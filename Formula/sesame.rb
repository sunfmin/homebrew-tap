class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.156/sesame-0.1.156-macos-universal.tar.gz"
  sha256 "c7e5b1aa79445edcd72364757ab50cd38e9f2fab5b49d1b0761b5e55d291c184"
  version "0.1.156"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
