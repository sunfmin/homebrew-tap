class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.193/slimfit-0.1.193-macos-universal.tar.gz"
  sha256 "0419b44c053de44fe5d1dadc09ca3d290f5042e56913194b64363a28efb67822"
  version "0.1.193"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
