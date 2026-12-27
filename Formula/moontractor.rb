class Moontractor < Formula
  # audience: agent
  # agent-when: Use when following an outcome across sessions, handing off a mandate, or verifying completion from evidence.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.80"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.80/moontractor-0.1.80-macos-arm64.tar.gz"
    sha256 "68c8309e72aca7a37c0719eaa588bcbe61c5622d26c7671a0739da8800060398"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.80/moontractor-0.1.80-linux-arm64.tar.gz"
      sha256 "ca4229ecfbcaf5a50af55332cb28f9f1c0e069e0f67ca511359918c684b667e5"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.80/moontractor-0.1.80-linux-x86_64.tar.gz"
      sha256 "d887a1feae0880ebaf1279e7b3850dd2ec6c9a39c93ca468e542e7f19145330c"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
