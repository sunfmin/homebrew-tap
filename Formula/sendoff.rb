class Sendoff < Formula
  # audience: agent
  # agent-when: Use when the owner asks to release command-line tools or how the nightly release went: it plans versions, then tags, publishes and installs them.
  desc "Releases command-line tools through a Homebrew tap, when asked or every night"
  homepage "https://github.com/sunfmin/sendoff"
  version "0.1.4"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/sunfmin/homebrew-tap/releases/download/sendoff-v0.1.4/sendoff-0.1.4-macos-arm64.tar.gz"
    sha256 "9152d02162f980924fd2969f70149c1025eec6206a6baac5f060147a0453e54a"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/sendoff/releases/download/v0.1.4/sendoff-0.1.4-linux-arm64.tar.gz"
      sha256 "ee55295bd167a368d0f2168819463f1f5c1db8b16ce40d60d0b760b04ffcb71d"
    end
    on_intel do
      url "https://github.com/sunfmin/sendoff/releases/download/v0.1.4/sendoff-0.1.4-linux-x86_64.tar.gz"
      sha256 "7aafb681abbe4ef743e701ce14e198a217258565a514db19feae09558b6d89b7"
    end
  end

  def install
    bin.install "sendoff"
  end

  test do
    assert_equal "sendoff #{version}", shell_output("#{bin}/sendoff --version").strip
  end
end
