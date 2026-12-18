class KithAndKin < Formula
  # audience: agent
  # agent-when: Use when reading or writing a team's relationship ledger kept with `kith-and-kin` (`.kith` files): who a person or company is, what was said in their WeChat chats, open promises, where a deal stands; or when collecting WeChat chats, transcribing their voice messages, or distilling them into records, or a large group's know-how into wiki pages; or when working beside a member who answers people on WeChat, woken by each message or promise due.
  desc "Keeps a team's relationships, chats and promises as plain text in git"
  homepage "https://github.com/sunfmin/kith-and-kin"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/kith-and-kin-v0.1.24/kith-and-kin-0.1.24-macos-arm64.tar.gz"
  sha256 "264bea8cfb1f4bb7f90a544977606898c0a5b50418912aa603908d56ac62a19a"
  version "0.1.24"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "kith-and-kin"
  end

  test do
    assert_equal "kith-and-kin #{version}", shell_output("#{bin}/kith-and-kin --version").strip
  end
end
