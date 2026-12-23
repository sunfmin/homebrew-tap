class Moontractor < Formula
  # audience: agent
  # agent-when: Use when asked to follow an outcome across sessions, hand off a mandate, verify completion from evidence, or inspect Moon Tractor jobs and changes.
  desc "Carry mandates across agent sessions and track evidence for each outcome"
  homepage "https://github.com/sunfmin/moontractor"
  version "0.1.67"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/moontractor-v0.1.67/moontractor-0.1.67-macos-arm64.tar.gz"
    sha256 "05696a5aa3b8e71a83f13a831188344d76f189e05b939aae09510598e0a69e6c"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.67/moontractor-0.1.67-linux-arm64.tar.gz"
      sha256 "571c17a174b20c476f16e70a3f35d49742f516aca20fda737bca81a0511af739"
    end
    on_intel do
      url "https://github.com/sunfmin/moontractor/releases/download/v0.1.67/moontractor-0.1.67-linux-x86_64.tar.gz"
      sha256 "5ee6010c71b217b4853b1bd824f35da806f956706c4561c5853827dd87dd14c8"
    end
  end

  def install
    bin.install "moontractor"
  end

  test do
    assert_equal "moontractor #{version}", shell_output("#{bin}/moontractor --version").strip
  end
end
