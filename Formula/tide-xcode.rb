class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.12/tide-xcode-0.1.12-macos-arm64.tar.gz"
  sha256 "14f9c7baf3b2a02d4b9108040d042ff895e64a8705807a92f73f0e6b871db75c"
  version "0.1.12"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
