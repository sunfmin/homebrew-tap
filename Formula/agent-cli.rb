class AgentCli < Formula
  # audience: agent
  # agent-when: Use when a task builds or designs a new CLI or command-line tool, whatever it does and whether or not it mentions agents or Rust; adds a subcommand to a Rust CLI, or changes or fixes its code, tests or gate.sh; decides a CLI's output, errors, help or release; bumps a tool's agent-cli pin; or meets a gate red because Cargo.toml pins Flux (flux-rs) at another revision than flux-toolchain was built from. It says how every command-line tool (CLI) is built here — in Rust, read first by an AI agent, with pure crates checked by Flux, a thin effect layer, help as the only manual, one JSON object on stdout, no state in the process, released for macOS, Linux and Windows through Homebrew and Scoop. Load it together with any general design skill, since it fixes the language and structure those leave open.
  desc "Rules and generator for Rust CLIs whose help is the manual agents read first"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.117"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.117/agent-cli-0.1.117-macos-universal.tar.gz"
    sha256 "2f3eca6bed836520affcad6cc30b163757e7bfc7622e3e17b3730d44bd9c127a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.117/agent-cli-0.1.117-linux-arm64.tar.gz"
      sha256 "14ae0d250f6de27f7ce5b69761384c4ac527c8c70d14e0ea5d5efb6c1f7bff1a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.117/agent-cli-0.1.117-linux-x86_64.tar.gz"
      sha256 "f0ece3909e06d24caf7b6f9963bc424a29c145f7ab7c2f68de62b18e3f90ee8e"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
