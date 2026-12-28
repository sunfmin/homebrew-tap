class Moontractor < Formula
  # audience: agent
  # agent-when: Use when following an outcome across sessions, handing off a mandate, or verifying completion from evidence.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.81"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.81/moontractor-0.1.81-macos-arm64.tar.gz"
    sha256 "d15277d04264ece2970010c688e65802f967a1ff351292247ae63344bd6b6857"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.81/moontractor-0.1.81-linux-arm64.tar.gz"
      sha256 "4eb5389a85a181803317dbb7f557116cdb2c05ee8d75cd906c3e49c211052588"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.81/moontractor-0.1.81-linux-x86_64.tar.gz"
      sha256 "8b4f300d9da70a7406560f119c2993a9d672fa64aa38a16e8b323ab8b25e0187"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
