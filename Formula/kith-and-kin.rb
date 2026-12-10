class KithAndKin < Formula
  desc "A team's relationships as plain text in git, for AI agents"
  homepage "https://github.com/sunfmin/kith-and-kin"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.5/kith-and-kin-0.1.5-macos-arm64.tar.gz"
  sha256 "5b80ee6c6c15701ebad836d895bf611dbddc7f685e3c3d4533f3b998635e1424"
  version "0.1.5"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
