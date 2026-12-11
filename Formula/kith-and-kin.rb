class KithAndKin < Formula
  desc "A team's relationships as plain text in git, for AI agents"
  homepage "https://github.com/sunfmin/kith-and-kin"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.8/kith-and-kin-0.1.8-macos-arm64.tar.gz"
  sha256 "fc90db17bc3c72da6a529da91cf9b015ea5866fafa68d9fc28cb8554b1ecf3c4"
  version "0.1.8"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
