class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.49"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.49/hoist-0.1.49-macos-universal.tar.gz"
    sha256 "0ca0f349db9b2bc58b7971e91f16e42994fc2454d6486a1f801f9d1ddaedcfd6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.49/hoist-0.1.49-linux-arm64.tar.gz"
      sha256 "e1355c68c7d2e9a95151743e71558cc9d97de1ca06adbb051037c0c8ae4c7b51"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.49/hoist-0.1.49-linux-x86_64.tar.gz"
      sha256 "a089a090c313cd18350f444f53fa029e078a03ec8988ff1138d277d0265b5170"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
