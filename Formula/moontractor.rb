class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.77"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.77/moontractor-0.1.77-macos-arm64.tar.gz"
    sha256 "90ac6adca5b2194422137d4e64a32df4a1b7d15a4038b11701d76ae144ccfe90"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.77/moontractor-0.1.77-linux-arm64.tar.gz"
      sha256 "8bf535b11b1e58655d8dee1e1f2b4d9ef3d28cc98050c79aa6095bd9c113454e"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.77/moontractor-0.1.77-linux-x86_64.tar.gz"
      sha256 "7404ba122e6b49eb521d2b3967c616ade9a6a4f94ac17710a9724b038afa603e"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
