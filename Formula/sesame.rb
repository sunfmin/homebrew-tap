class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.150/sesame-0.1.150-macos-universal.tar.gz"
  sha256 "4827198f76c9db60c1282f46c22c3f8b382d2d4b2b3aa190981658d3d19d9637"
  version "0.1.150"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
