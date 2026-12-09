class KithAndKin < Formula
  desc "A team's relationships as plain text in git, for AI agents"
  homepage "https://github.com/sunfmin/kith-and-kin"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.3/kith-and-kin-0.1.3-macos-arm64.tar.gz"
  sha256 "5fbd82b3884f71299e759f2ca9d7ee712d2757b5a533af7c7024e1db23bb67e9"
  version "0.1.3"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
