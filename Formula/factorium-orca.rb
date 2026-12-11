class FactoriumOrca < Formula
  desc "factorium-orca"
  homepage "https://github.com/sunfmin/factorium-orca"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.2/factorium-orca-0.1.2-macos-arm64.tar.gz"
  sha256 "fed5abed440bc7b5f4dd87dcb1ea74de3aa20d83bc1a36490324870fbb9cb48b"
  version "0.1.2"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
