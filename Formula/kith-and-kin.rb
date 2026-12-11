class KithAndKin < Formula
  desc "A team's relationships as plain text in git, for AI agents"
  homepage "https://github.com/sunfmin/kith-and-kin"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.9/kith-and-kin-0.1.9-macos-arm64.tar.gz"
  sha256 "9c89e58ae50027a7f9a6bb7c405bed5a9d02e1c924ccb1898bfe46853c0e5076"
  version "0.1.9"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
