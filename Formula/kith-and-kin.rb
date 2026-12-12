class KithAndKin < Formula
  desc "A team's relationships as plain text in git, for AI agents"
  homepage "https://github.com/sunfmin/kith-and-kin"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.13/kith-and-kin-0.1.13-macos-arm64.tar.gz"
  sha256 "9eedfb04430a9393bebbfce20e3a7bec2fa12c2d8d229d17dde37c235172054c"
  version "0.1.13"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
