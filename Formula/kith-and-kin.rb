class KithAndKin < Formula
  desc "A team's relationships as plain text in git, for AI agents"
  homepage "https://github.com/sunfmin/kith-and-kin"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.6/kith-and-kin-0.1.6-macos-arm64.tar.gz"
  sha256 "7d051a35b832a15b5fbbd41ef9f34631500a32904268f6fd129f7d96c8aa9f01"
  version "0.1.6"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
