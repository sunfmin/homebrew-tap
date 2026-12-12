class KithAndKin < Formula
  desc "A team's relationships as plain text in git, for AI agents"
  homepage "https://github.com/sunfmin/kith-and-kin"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.13/kith-and-kin-0.1.13-macos-arm64.tar.gz"
  sha256 "e46ac122350a0f4eb9f00952720f47c4b64674a866ff7e6b7a45abb7fa2c6d63"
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
