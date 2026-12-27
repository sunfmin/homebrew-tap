class Sendoff < Formula
  # audience: agent
  # agent-when: Use when the owner asks to release command-line tools: it plans versions and order, then tags, publishes and installs them.
  desc "Releases command-line tools through a Homebrew tap, in order, once asked"
  homepage "https://github.com/sunfmin/sendoff"
  version "0.1.2"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/sendoff-v0.1.2/sendoff-0.1.2-macos-arm64.tar.gz"
    sha256 "3930346e3d1c10e9fb36fa424c9159231d0b05e041d5bc4b4b5eddaca66fa4d4"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/sendoff/releases/download/v0.1.2/sendoff-0.1.2-linux-arm64.tar.gz"
      sha256 "4916e3f70e46692c6543b6890dc7a23ecf4c693c55dad727190dd52349fe37c0"
    end
    on_intel do
      url "https://github.com/sunfmin/sendoff/releases/download/v0.1.2/sendoff-0.1.2-linux-x86_64.tar.gz"
      sha256 "11920ad06171d3a324858b52b23cd6d09f2dd7f855c02c1a16ee71b0f61b149d"
    end
  end

  def install
    bin.install "sendoff"
  end

  test do
    assert_equal "sendoff #{version}", shell_output("#{bin}/sendoff --version").strip
  end
end
