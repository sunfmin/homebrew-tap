class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.47/rolesmith-0.1.47-macos-universal.tar.gz"
  sha256 "587eceb82e0681b91d79b9ba86db8d010c1a13023abd4a8ff3fa2ca5685be263"
  version "0.1.47"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
