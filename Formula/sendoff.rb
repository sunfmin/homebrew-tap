class Sendoff < Formula
  # audience: agent
  # agent-when: Use when the owner asks to release command-line tools: it plans versions and order, then tags, publishes and installs them.
  desc "Releases command-line tools through a Homebrew tap, in order, once asked"
  homepage "https://github.com/sunfmin/sendoff"
  version "0.1.3"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/sunfmin/homebrew-tap/releases/download/sendoff-v0.1.3/sendoff-0.1.3-macos-arm64.tar.gz"
    sha256 "d3c756f5680df02eb54bda3e54ae252a9c518bab9d80692096166cf7fbca6260"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/sendoff/releases/download/v0.1.3/sendoff-0.1.3-linux-arm64.tar.gz"
      sha256 "16e58a2fb09cedb4b30b74546568ea701e2c6c4decd8202f6eb68eb59a620722"
    end
    on_intel do
      url "https://github.com/sunfmin/sendoff/releases/download/v0.1.3/sendoff-0.1.3-linux-x86_64.tar.gz"
      sha256 "7331652f8574c7ad6d4b05dd1791145d22f63bac0ec5ea979031b1beadc6a1c8"
    end
  end

  def install
    bin.install "sendoff"
  end

  test do
    assert_equal "sendoff #{version}", shell_output("#{bin}/sendoff --version").strip
  end
end
