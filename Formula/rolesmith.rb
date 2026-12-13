class Rolesmith < Formula
  desc "Roles for any coding agent"
  homepage "https://github.com/sunfmin/rolesmith"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/rolesmith-v0.1.121/rolesmith-0.1.121-macos-universal.tar.gz"
  sha256 "dcdfc24a47d78e2ea655a9e8f9167a7e671a5e41635aaf206a481886d399d9f0"
  version "0.1.121"
  license "MIT"

  depends_on :macos

  def install
    bin.install "rolesmith"
  end

  test do
    assert_equal "rolesmith #{version}", shell_output("#{bin}/rolesmith --version").strip
  end
end
