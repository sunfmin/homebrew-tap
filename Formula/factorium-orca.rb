class FactoriumOrca < Formula
  desc "factorium-orca"
  homepage "https://github.com/sunfmin/factorium-orca"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.0/factorium-orca-0.1.0-macos-arm64.tar.gz"
  sha256 "8d4eeec994c587ab59527da71bb31b99be4fde8614704c617179843cccff5169"
  version "0.1.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
