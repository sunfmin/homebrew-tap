class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.115/rolesmith-0.1.115-macos-universal.tar.gz"
  sha256 "c77e14cecfa80c97fa7ca7c92aa60a4f085437e70ac5cb81cbf97664b3c6b3ba"
  version "0.1.115"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
