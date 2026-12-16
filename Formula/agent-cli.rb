class AgentCli < Formula
  # audience: agent
  # agent-when: Use when a task builds or designs a new CLI or command-line tool, whatever it does and whether or not it mentions agents or Rust; adds a subcommand to a Rust CLI, or changes or fixes its code, tests or gate.sh; decides a CLI's output, errors, help or release; bumps a tool's agent-cli pin; or meets a gate red because Cargo.toml pins Flux (flux-rs) at another revision than flux-toolchain was built from. It says how every command-line tool (CLI) is built here — in Rust, read first by an AI agent, with pure crates checked by Flux, a thin effect layer, help as the only manual, one JSON object on stdout, no state in the process, released for macOS, Linux and Windows through Homebrew and Scoop. Load it together with any general design skill, since it fixes the language and structure those leave open.
  desc "Rules and generator for Rust CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.107"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.107/agent-cli-0.1.107-macos-universal.tar.gz"
    sha256 "b85fa90264e034c919199ad73b1e531c3b76714f73a12b6f2a76315660193e2d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.107/agent-cli-0.1.107-linux-arm64.tar.gz"
      sha256 "0d0e6b5d0403e14ee72fad93d42f1f96c23d9aac8dd18f16dfde02429fccf66a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.107/agent-cli-0.1.107-linux-x86_64.tar.gz"
      sha256 "c3f7aaed37800ca048536dafc1efd1337891baead892b5c5f22b068d8dd175e9"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
