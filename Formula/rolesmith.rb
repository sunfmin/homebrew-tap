class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.116/rolesmith-0.1.116-macos-universal.tar.gz"
  sha256 "469abde26850b38734ac073ec65267f7c86c0baab4093b89e5dea3020702bd51"
  version "0.1.116"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
