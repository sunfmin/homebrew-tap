class KithAndKin < Formula
  # audience: agent
  # agent-when: Use when reading or writing a team's relationship ledger kept with `kith-and-kin` (`.kith` files): who a person or company is, what was said in their WeChat chats, open promises, where a deal stands; or when collecting WeChat chats, transcribing their voice messages, or distilling them into records, or a large group's know-how into wiki pages; or when working beside a member who answers people on WeChat, woken by each message or promise due.
  desc "Keeps a team's relationships, chats and promises as plain text in git"
  homepage "https://github.com/sunfmin/kith-and-kin"
  version "0.1.28"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.28/kith-and-kin-0.1.28-macos-arm64.tar.gz"
    sha256 "0e3f5ff3868b58c71789adaf52b86676a6a6eab3607badd329e9f1a2c9b29a05"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/kith-and-kin/releases/download/v0.1.28/kith-and-kin-0.1.28-linux-arm64.tar.gz"
      sha256 "8ce99401248e0f2daa870905625ba596a6ddc4bdb4fa5894ee8ba09fc664a45b"
    end
    on_intel do
      url "https://github.com/sunfmin/kith-and-kin/releases/download/v0.1.28/kith-and-kin-0.1.28-linux-x86_64.tar.gz"
      sha256 "a5438033052b3970ee93294e74d67045e525a2e23c5c9eaefd9b9e05b430ed45"
    end
  end

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
