class KithAndKin < Formula
  # audience: agent
  # agent-when: Use when reading or writing a team's relationship ledger kept with `kith-and-kin` (`.kith` files): who a person or company is, what was said in their WeChat chats, open promises, where a deal stands; or when collecting WeChat chats, transcribing their voice messages, or distilling them into records, or a large group's know-how into wiki pages; or when working beside a member who answers people on WeChat, woken by each message or promise due.
  desc "Keeps a team's relationships, chats and promises as plain text in git"
  homepage "https://github.com/sunfmin/kith-and-kin"
  version "0.1.26"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.26/kith-and-kin-0.1.26-macos-arm64.tar.gz"
    sha256 "10431c7efb7eddfd1902b6a6081d14823a600499d7581318bc01227dc14c7e47"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/kith-and-kin/releases/download/v0.1.26/kith-and-kin-0.1.26-linux-arm64.tar.gz"
      sha256 "1fa4da774bee6cb4e88b3e86424001194dbb2fc5a887ca0b55b1075bbcd1fea6"
    end
    on_intel do
      url "https://github.com/sunfmin/kith-and-kin/releases/download/v0.1.26/kith-and-kin-0.1.26-linux-x86_64.tar.gz"
      sha256 "b6ac210002c72dbb8ed9dba5d8812b86237a31a321a22e5df81f229d68ae3c2a"
    end
  end

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
