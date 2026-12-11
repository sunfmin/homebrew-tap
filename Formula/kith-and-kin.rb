class KithAndKin < Formula
  desc "A team's relationships as plain text in git, for AI agents"
  homepage "https://github.com/sunfmin/kith-and-kin"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.11/kith-and-kin-0.1.11-macos-arm64.tar.gz"
  sha256 "061089c2ef04e191399504f6bfdf723398674e93373df426cf95e111d443cb9f"
  version "0.1.11"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
