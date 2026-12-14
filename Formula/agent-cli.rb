class AgentCli < Formula
  # audience: agent
  # agent-when: Use when the user wants to build or design a new CLI or command-line tool, whatever it does and whether or not they mention agents or Rust, wants a new subcommand, or is deciding a CLI's output, errors, help or release. It says how every command-line tool (CLI) is built here — in Rust, read first by an AI agent, with pure crates checked by Flux, a thin effect layer, help as the only manual, one JSON object on stdout, no state in the process, released for macOS, Linux and Windows through Homebrew and Scoop. Load it together with any general design skill, since it fixes the language and structure those leave open.
  desc "Rules and generator for Rust CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.98"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.98/agent-cli-0.1.98-macos-universal.tar.gz"
    sha256 "40c1c50342d0c4f0efab64f24d4f4a20961347f9ee189bfbf3e636a804fa8d3e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.98/agent-cli-0.1.98-linux-arm64.tar.gz"
      sha256 "537a528d86954f0174a16f784e9fd88ba98dbbbe99a0f427994bf5b1c0a70ab9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.98/agent-cli-0.1.98-linux-x86_64.tar.gz"
      sha256 "5c8a2eace9c1a57e96972097d40bcb7ddaf7caecab24fe003b57bc287ab30082"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
