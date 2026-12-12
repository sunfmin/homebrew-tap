class KithAndKin < Formula
  desc "A team's relationships as plain text in git, for AI agents"
  homepage "https://github.com/sunfmin/kith-and-kin"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.13/kith-and-kin-0.1.13-macos-arm64.tar.gz"
  sha256 "57eed7fddf97404be762749396e1cf313477eff21fb651392d0816378a7d48c5"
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
