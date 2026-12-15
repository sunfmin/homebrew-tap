class AgentCli < Formula
  # audience: agent
  # agent-when: Use when the user wants to build or design a new CLI or command-line tool, whatever it does and whether or not they mention agents or Rust, wants a new subcommand, or is deciding a CLI's output, errors, help or release. It says how every command-line tool (CLI) is built here — in Rust, read first by an AI agent, with pure crates checked by Flux, a thin effect layer, help as the only manual, one JSON object on stdout, no state in the process, released for macOS, Linux and Windows through Homebrew and Scoop. Load it together with any general design skill, since it fixes the language and structure those leave open.
  desc "Rules and generator for Rust CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.101"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.101/agent-cli-0.1.101-macos-universal.tar.gz"
    sha256 "9ef772c2504b5721b08d32090169bce7f6b2d5322ba93284db0193990a5edeb0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.101/agent-cli-0.1.101-linux-arm64.tar.gz"
      sha256 "412a84d676ab39197c6ea05bfe4a4c8f5b8a5cfa965615f505851917f0e7bb4f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.101/agent-cli-0.1.101-linux-x86_64.tar.gz"
      sha256 "326fe80b40d9d17d412a602ce8b31aa9c74bbdbc999a945ff65f6e832a595782"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
