class KithAndKin < Formula
  desc "A team's relationships as plain text in git, for AI agents"
  homepage "https://github.com/sunfmin/kith-and-kin"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.4/kith-and-kin-0.1.4-macos-arm64.tar.gz"
  sha256 "34e79403b30045f666532f0a810fa1c1bbad21bf4a9a47db568f8af48b2c5adf"
  version "0.1.4"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
