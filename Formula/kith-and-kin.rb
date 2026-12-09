class KithAndKin < Formula
  desc "A team's relationships as plain text in git, for AI agents"
  homepage "https://github.com/sunfmin/kith-and-kin"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.1/kith-and-kin-0.1.1-macos-arm64.tar.gz"
  sha256 "c7030e02709ed166aad54bd5e9d90cd25ca68c4c05511d7b9ec920218b392f9e"
  version "0.1.1"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
