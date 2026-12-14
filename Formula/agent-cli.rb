class AgentCli < Formula
  # audience: agent
  # agent-when: Use when the user wants to build or design a new CLI or command-line tool, whatever it does and whether or not they mention agents or Rust, wants a new subcommand, or is deciding a CLI's output, errors, help or release. It says how every command-line tool (CLI) is built here — in Rust, read first by an AI agent, with pure crates checked by Flux, a thin effect layer, help as the only manual, one JSON object on stdout, no state in the process, released for macOS, Linux and Windows through Homebrew and Scoop. Load it together with any general design skill, since it fixes the language and structure those leave open.
  desc "Rules and generator for Rust CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.96"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.96/agent-cli-0.1.96-macos-universal.tar.gz"
    sha256 "ae631d89114ebb74a4d64767cce530908d85976991ee5c6b97ec4835775d10aa"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.96/agent-cli-0.1.96-linux-arm64.tar.gz"
      sha256 "b0b723af7f3c91463d2ebf0e283b1aaddfca3f3c532f38190c76cd7815265937"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.96/agent-cli-0.1.96-linux-x86_64.tar.gz"
      sha256 "e4c6e4f6dd7d7ee077b8f95899586e4d0d91a2dc6b92da964258deb231fa42dc"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
