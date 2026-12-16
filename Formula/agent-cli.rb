class AgentCli < Formula
  # audience: agent
  # agent-when: Use when a task builds or designs a new CLI or command-line tool, whatever it does and whether or not it mentions agents or Rust; adds a subcommand to a Rust CLI, or changes or fixes its code, tests or gate.sh; decides a CLI's output, errors, help or release; bumps a tool's agent-cli pin; or meets a gate red because Cargo.toml pins Flux (flux-rs) at another revision than flux-toolchain was built from. It says how every command-line tool (CLI) is built here — in Rust, read first by an AI agent, with pure crates checked by Flux, a thin effect layer, help as the only manual, one JSON object on stdout, no state in the process, released for macOS, Linux and Windows through Homebrew and Scoop. Load it together with any general design skill, since it fixes the language and structure those leave open.
  desc "Rules and generator for Rust CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.105"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.105/agent-cli-0.1.105-macos-universal.tar.gz"
    sha256 "68b55b526f67d0e8609778a4205f3c7ca2b42d4ff65350b999c222c2a5c9018e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.105/agent-cli-0.1.105-linux-arm64.tar.gz"
      sha256 "4a860a1ea50f45a723ffbe8420f7cfec4f5763287997d546f758cce9b39c128d"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.105/agent-cli-0.1.105-linux-x86_64.tar.gz"
      sha256 "9c42b5b33c9ef5c1edd431fe7c01ed5b06da637e233f9e268b14435441bce1f1"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
