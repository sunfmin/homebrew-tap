class AgentCli < Formula
  # audience: agent
  # agent-when: Use when a task builds or designs a new CLI or command-line tool, whatever it does and whether or not it mentions agents or Rust; adds a subcommand to a Rust CLI, or changes or fixes its code, tests or gate.sh; decides a CLI's output, errors, help or release; bumps a tool's agent-cli pin; or meets a gate red because Cargo.toml pins Flux (flux-rs) at another revision than flux-toolchain was built from. It says how every command-line tool (CLI) is built here — in Rust, read first by an AI agent, with pure crates checked by Flux, a thin effect layer, help as the only manual, one JSON object on stdout, no state in the process, released for macOS, Linux and Windows through Homebrew and Scoop. Load it together with any general design skill, since it fixes the language and structure those leave open.
  desc "Rules and generator for Rust CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.103"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.103/agent-cli-0.1.103-macos-universal.tar.gz"
    sha256 "b1b72cf97cc732dcb02415c62346a8ed0da348b27153dfb672bbb7f4aa408897"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.103/agent-cli-0.1.103-linux-arm64.tar.gz"
      sha256 "04fb39a40a613e705aaf0dce4593e279ac89e2c5f9e10183cc0f92e393de4293"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.103/agent-cli-0.1.103-linux-x86_64.tar.gz"
      sha256 "6afe9d92c361deaf135bdfc36701d2062efe01da963779cb8a0f2d7bf61fc003"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
