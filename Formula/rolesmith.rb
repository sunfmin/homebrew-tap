class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.114/rolesmith-0.1.114-macos-universal.tar.gz"
  sha256 "2ecb1e8afb7517cdf239fb3f99b097edef824008b96988daa1ad444192994942"
  version "0.1.114"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
