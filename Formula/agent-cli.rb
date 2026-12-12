class AgentCli < Formula
  desc "How every command-line tool is built here, as a tool whose help is the manual"
  homepage "https://github.com/sunfmin/agent-cli"
  version "0.1.87"
  license "MIT"
  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.87/agent-cli-0.1.87-macos-universal.tar.gz"
    sha256 "f79d1a17d4fe71e0a3eacea69b75bb1e595c87421b6ebb2bb24253f41e3c3284"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.87/agent-cli-0.1.87-linux-arm64.tar.gz"
      sha256 "d35e6369dce776d722414837777c498a3e9ae96ce99ade9151bfe29899a020ec"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/agent-cli-v0.1.87/agent-cli-0.1.87-linux-x86_64.tar.gz"
      sha256 "4a510916a1c3ac1132850e8b93187d665290f503569b9567446c5bdc6ee03351"
    end
  end

  def install
    bin.install "agent-cli"
  end

  test do
    assert_equal "agent-cli #{version}", shell_output("#{bin}/agent-cli --version").strip
  end
end
