class Sesame < Formula
  desc "Sign in to SaaS APIs from the terminal via OAuth and call their REST APIs"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.82/sesame-0.1.82-macos-universal.tar.gz"
  sha256 "2ca2581d3f8589fac8bd5b5ca35b133425725cd61cfe375c8839b378e524296a"
  version "0.1.82"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
