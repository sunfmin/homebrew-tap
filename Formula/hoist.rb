class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.67"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.67/hoist-0.1.67-macos-universal.tar.gz"
    sha256 "103b9f87ce08a80fe9833ae9679bbd874f3f9f4e7f0c480ee59076e3261ecaa9"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.67/hoist-0.1.67-linux-arm64.tar.gz"
      sha256 "822e4e1c3eb18b47c746737800eb602abfafc6ae4bbcfbef7afa4151b2e00283"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.67/hoist-0.1.67-linux-x86_64.tar.gz"
      sha256 "a3def6b4023c84ed16dc348137f1263cba378f736d07239e4b49c3cf527b8ef4"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
