class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.87"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.87/hoist-0.1.87-macos-universal.tar.gz"
    sha256 "ac5d9ae187f611fa47ed9bff33875aba2a213447ccdc117674a8e8f4764cd659"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.87/hoist-0.1.87-linux-arm64.tar.gz"
      sha256 "b5a60c02a8aed9b8acb505bc699822010d7106b477dba619eebd129c45a49b5b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.87/hoist-0.1.87-linux-x86_64.tar.gz"
      sha256 "b31163d8a0fe08e55c161ccdcc4de1668b7d7bf686520e265ed9190fcaed5862"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
