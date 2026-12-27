class KithAndKin < Formula
  # audience: agent
  # agent-when: Use when reading or writing `.kith` relationship records, or collecting and distilling WeChat chats into them.
  desc "Keeps a team's relationships, chats and promises as plain text in git"
  homepage "https://github.com/sunfmin/kith-and-kin"
  version "0.1.31"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.31/kith-and-kin-0.1.31-macos-arm64.tar.gz"
    sha256 "f09b4376a098820209c40762c6f140d4b4a76006ff583778a7dfea086e3fdf64"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/kith-and-kin/releases/download/v0.1.31/kith-and-kin-0.1.31-linux-arm64.tar.gz"
      sha256 "f25d109eec1fc6824fa3faa05ec94f82ec96ae859415c2a46227d5522571917b"
    end
    on_intel do
      url "https://github.com/sunfmin/kith-and-kin/releases/download/v0.1.31/kith-and-kin-0.1.31-linux-x86_64.tar.gz"
      sha256 "eb0b442545f96e241cef50d4fd99b5e7dc94b236d768abc8f4f418a47b134773"
    end
  end

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
