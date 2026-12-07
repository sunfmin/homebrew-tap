class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.34/truefit-0.1.34-macos-universal.tar.gz"
  sha256 "7a80dc879b3a14732d2eefe86b582f0dce9d1e72ca70b30aac393ff5af5f93b0"
  version "0.1.34"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
