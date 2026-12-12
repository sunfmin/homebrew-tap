class FactoriumOrca < Formula
  desc "factorium-orca"
  homepage "https://github.com/sunfmin/factorium-orca"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.3/factorium-orca-0.1.3-macos-arm64.tar.gz"
  sha256 "9201166c064d6a6194aea4a92cc74aaf3a0f533cc31e8e7e3198a439082c6271"
  version "0.1.3"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
