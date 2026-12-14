class TideXcode < Formula
  desc "tide-xcode"
  homepage "https://github.com/sunfmin/tide-xcode"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/tide-xcode-v0.1.17/tide-xcode-0.1.17-macos-arm64.tar.gz"
  sha256 "d6e7996038a452cc43d44a80d3d7a5e7dc96b62bbfdc5ee4d67beb1ceded7c97"
  version "0.1.17"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "tide-xcode"
  end

  test do
    assert_equal "tide-xcode #{version}", shell_output("#{bin}/tide-xcode --version").strip
  end
end
