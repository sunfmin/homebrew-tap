class KithAndKin < Formula
  # audience: agent
  # agent-when: Use when reading or writing a team's relationship ledger kept with `kith-and-kin` (`.kith` files): who a person or company is, what was said in their WeChat chats, open promises, where a deal stands; or when collecting WeChat chats, transcribing their voice messages, or distilling them into records, or a large group's know-how into wiki pages; or when working beside a member who answers people on WeChat, woken by each message or promise due.
  desc "Keeps a team's relationships, chats and promises as plain text in git"
  homepage "https://github.com/sunfmin/kith-and-kin"
  version "0.1.30"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.30/kith-and-kin-0.1.30-macos-arm64.tar.gz"
    sha256 "50f4c9324c003eb113adeaffdd4702629c08d60a23e3912ebcf40e74dce13b09"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/kith-and-kin/releases/download/v0.1.30/kith-and-kin-0.1.30-linux-arm64.tar.gz"
      sha256 "0125d9caa45587732a0c9cee68558bffe8dbf7e9e099be08bd0387894e91825b"
    end
    on_intel do
      url "https://github.com/sunfmin/kith-and-kin/releases/download/v0.1.30/kith-and-kin-0.1.30-linux-x86_64.tar.gz"
      sha256 "8acb402bf4e950c0759211b80f0809949465f482328f5dff8a6a31a3d673265e"
    end
  end

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
