class KithAndKin < Formula
  # audience: agent
  # agent-when: Use when reading or writing a team's relationship ledger kept with `kith-and-kin` (`.kith` files): who a person or company is, what was said in their WeChat chats, open promises, where a deal stands; or when collecting WeChat chats, transcribing their voice messages, or distilling them into records, or a large group's know-how into wiki pages; or when working beside a member who answers people on WeChat, woken by each message or promise due.
  desc "Keeps a team's relationships, chats and promises as plain text in git"
  homepage "https://github.com/sunfmin/kith-and-kin"
  version "0.1.27"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.27/kith-and-kin-0.1.27-macos-arm64.tar.gz"
    sha256 "83c524c6e7281820d776cec684f3f37bcb439f84447dc49fb07472b372b3b95a"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/kith-and-kin/releases/download/v0.1.27/kith-and-kin-0.1.27-linux-arm64.tar.gz"
      sha256 "a8ae25462e9c6caf8b0befe46bd0ea6398475e09de6aa489b929a760f7d77334"
    end
    on_intel do
      url "https://github.com/sunfmin/kith-and-kin/releases/download/v0.1.27/kith-and-kin-0.1.27-linux-x86_64.tar.gz"
      sha256 "192439b294363b006e71e8c44766f843eefa05c3c9fd3573e4e69976f7d1f443"
    end
  end

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
