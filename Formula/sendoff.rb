class Sendoff < Formula
  # audience: agent
  # agent-when: Use when the owner asks to release command-line tools or how the nightly release went: it plans versions, then tags, publishes and installs them.
  desc "Releases command-line tools through a Homebrew tap, when asked or every night"
  homepage "https://github.com/sunfmin/sendoff"
  version "0.1.5"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma
    url "https://github.com/sunfmin/homebrew-tap/releases/download/sendoff-v0.1.5/sendoff-0.1.5-macos-arm64.tar.gz"
    sha256 "3401e7a2783f221a1873041e7f40ce6c4f55a0239b05c235c27e2173fbfb1711"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/sendoff/releases/download/v0.1.5/sendoff-0.1.5-linux-arm64.tar.gz"
      sha256 "d230782fbd04aae0d0f1341e9ea427238c08c6498a85f60a320c22850fd07f1e"
    end
    on_intel do
      url "https://github.com/sunfmin/sendoff/releases/download/v0.1.5/sendoff-0.1.5-linux-x86_64.tar.gz"
      sha256 "9eb97e00614a9fa2339f8527bc33f642a10d9248122dbf43ded64e1d2abde8e6"
    end
  end

  def install
    bin.install "sendoff"
  end

  test do
    assert_equal "sendoff #{version}", shell_output("#{bin}/sendoff --version").strip
  end
end
