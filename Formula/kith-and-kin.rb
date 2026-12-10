class KithAndKin < Formula
  desc "A team's relationships as plain text in git, for AI agents"
  homepage "https://github.com/sunfmin/kith-and-kin"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.6/kith-and-kin-0.1.6-macos-arm64.tar.gz"
  sha256 "ce8d4be9c6b95b257fd7d4e2feaab6c1ca084a9d347b289121e77f11a144b13b"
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
