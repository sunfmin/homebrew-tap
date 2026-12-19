class AgentCli < Formula
  # audience: agent
  # agent-when: Use when a task builds or designs a new CLI or command-line tool, whatever it does and whether or not it mentions agents or Rust; adds a subcommand to a Rust CLI, or changes or fixes its code, tests or gate.sh; decides a CLI's output, errors, help or release; bumps a tool's agent-cli pin; or meets a gate red because Cargo.toml pins Flux (flux-rs) at another revision than flux-toolchain was built from. It says how every command-line tool (CLI) is built here — in Rust, read first by an AI agent, with pure crates checked by Flux, a thin effect layer, help as the only manual, one JSON object on stdout, no state in the process, released for macOS, Linux and Windows through Homebrew and Scoop. Load it together with any general design skill, since it fixes the language and structure those leave open.
  desc "Rules and generator for Rust CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.111"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.111/agent-cli-0.1.111-macos-universal.tar.gz"
    sha256 "f3b8668bdae4a6335129ce3b7661d02620b483602bdc051e5591f9d622402b8d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.111/agent-cli-0.1.111-linux-arm64.tar.gz"
      sha256 "66a6cb607d24f1fd6c9810cd1febffa3b283f8f303f082887fba396795ca8b74"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.111/agent-cli-0.1.111-linux-x86_64.tar.gz"
      sha256 "afeacb9c12ff245e2e43c1e3dfcf710bc824ecad43261e26f2a5f378ed382b3c"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
