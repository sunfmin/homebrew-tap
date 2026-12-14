class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.194/slimfit-0.1.194-macos-universal.tar.gz"
  sha256 "4e6aa23a60004bbeac2cb66f5f1616aa3490ea679e9ea16b3919c5da675b5e7b"
  version "0.1.194"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
