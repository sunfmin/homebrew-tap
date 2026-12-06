class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.105/sesame-0.1.105-macos-universal.tar.gz"
  sha256 "5c59efc6597ec2e47a646b3b2c7ee496c423f9dc9cdabcb19766d3c34fdf64a0"
  version "0.1.105"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
