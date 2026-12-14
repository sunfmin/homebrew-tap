class AgentCli < Formula
  # audience: agent
  # agent-when: Use when the user wants to build or design a new CLI or command-line tool, whatever it does and whether or not they mention agents or Rust, wants a new subcommand, or is deciding a CLI's output, errors, help or release. It says how every command-line tool (CLI) is built here — in Rust, read first by an AI agent, with pure crates checked by Flux, a thin effect layer, help as the only manual, one JSON object on stdout, no state in the process, released for macOS, Linux and Windows through Homebrew and Scoop. Load it together with any general design skill, since it fixes the language and structure those leave open.
  desc "Rules and generator for Rust CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.94"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.94/agent-cli-0.1.94-macos-universal.tar.gz"
    sha256 "bd1e25c36823e38918d1ed9a76d5c45e50656e58d10fb9be059768be7a9926b8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.94/agent-cli-0.1.94-linux-arm64.tar.gz"
      sha256 "fe9346e18706fddc520eda15d01aab45c115590695cf6fe53326abb622e80df6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.94/agent-cli-0.1.94-linux-x86_64.tar.gz"
      sha256 "eb4e8a66a51d05f636832a7455ef491e30b74767d53965c99519c157ad25108d"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
