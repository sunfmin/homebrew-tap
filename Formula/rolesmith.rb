class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.71/rolesmith-0.1.71-macos-universal.tar.gz"
  sha256 "448adc1bbaf892490686f5aa3a9624c1559503cdb89972f837407e230f3ef8c1"
  version "0.1.71"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
