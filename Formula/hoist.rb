class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.89"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.89/hoist-0.1.89-macos-universal.tar.gz"
    sha256 "d068dcf4cd50d568ceac828b3aaa6a21d51cfc579c3f4ca9d7eafcb08ef92c52"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.89/hoist-0.1.89-linux-arm64.tar.gz"
      sha256 "1d8bb6d6efd94514c91f5aa8aad2aa61fad35da543846feae1150add09a6d811"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.89/hoist-0.1.89-linux-x86_64.tar.gz"
      sha256 "d609e311bb97a39fc10ae57b88a2401aba24c789ef4797438f1b80a529ec4d71"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
