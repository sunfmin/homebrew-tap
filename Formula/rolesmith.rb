class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.77/rolesmith-0.1.77-macos-universal.tar.gz"
  sha256 "ba7ecd71e551b9b7487f26a5fd9648d8a199170c9a9843bcf605be6633e8dd30"
  version "0.1.77"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
