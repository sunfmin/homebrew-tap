class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.51"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.51/hoist-0.1.51-macos-universal.tar.gz"
    sha256 "038942a7b1e642f43ee3788824474c0aa0dc6207078f481381d4f02eeb32f01b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.51/hoist-0.1.51-linux-arm64.tar.gz"
      sha256 "ae9ec231fa43b1c7f8dfa0d347551d856d91b9d3b9f0ca15cbe0a3701df14f0f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.51/hoist-0.1.51-linux-x86_64.tar.gz"
      sha256 "b3c8d66408aecdb97eab54020394a06a463c7e1b56865f5fa59340a9fe3d1179"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
