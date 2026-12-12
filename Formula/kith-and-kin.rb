class KithAndKin < Formula
  desc "A team's relationships as plain text in git, for AI agents"
  homepage "https://github.com/sunfmin/kith-and-kin"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.14/kith-and-kin-0.1.14-macos-arm64.tar.gz"
  sha256 "4eee8248e54dec39780a07c0b138e6c72122987d847dd83df5ac3fb24a74c23d"
  version "0.1.14"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
