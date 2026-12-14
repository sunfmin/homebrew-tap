class Sesame < Formula
  # audience: agent
  desc "Signs in to SaaS APIs over OAuth and calls their REST endpoints"
  homepage "https://github.com/sunfmin/sesame"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/sesame-v0.1.158/sesame-0.1.158-macos-universal.tar.gz"
  sha256 "eb6e4963a70c61e535c5fa30101743b0c328219111624be0b4e9d6a965fcdb9a"
  version "0.1.158"

  depends_on :macos

  def install
    bin.install "sesame"
  end

  test do
    assert_equal "sesame #{version}", shell_output("#{bin}/sesame --version").strip
  end
end
