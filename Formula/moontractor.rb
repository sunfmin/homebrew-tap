class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.79"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.79/moontractor-0.1.79-macos-arm64.tar.gz"
    sha256 "bc26274bff80c1cd47bbce973881bcb0f2adbad7dd5f710b84886ce9870c2547"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.79/moontractor-0.1.79-linux-arm64.tar.gz"
      sha256 "58bb134dcccc3a54496d7e52cf5aaaace3c729eb26d785f054538c5c4a8142c8"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.79/moontractor-0.1.79-linux-x86_64.tar.gz"
      sha256 "423d17db3f176bfe6d2775bcfd08c00d2b284e232c4bd4acaf933ef55ab5ef21"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
