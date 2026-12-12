class KithAndKin < Formula
  desc "A team's relationships as plain text in git, for AI agents"
  homepage "https://github.com/sunfmin/kith-and-kin"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.12/kith-and-kin-0.1.12-macos-arm64.tar.gz"
  sha256 "6fbcb885ac7b932bd7cb4911acff9399c22a095c7fc9e57f3d384b3042c5c59a"
  version "0.1.12"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
