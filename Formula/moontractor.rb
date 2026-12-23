class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.70"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.70/moontractor-0.1.70-macos-arm64.tar.gz"
    sha256 "f9ef77e75a9ad09982d0f3171fb3d09d4c02abd5cb7445c56bcf6e36cd3e7dc7"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.70/moontractor-0.1.70-linux-arm64.tar.gz"
      sha256 "9e6346a78f690cd0139a40ebd70fc76969c79da2e74c90a182f85843cd611952"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.70/moontractor-0.1.70-linux-x86_64.tar.gz"
      sha256 "ec228d3389e494e608d174b7b9a1e94810fa895305809895b5c85d378dc0d2d8"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
