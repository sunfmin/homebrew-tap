class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.8"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.8/hoist-0.1.8-macos-universal.tar.gz"
    sha256 "891e45e51a4125264740a39225be2f5f9406976f84fffaf602b917044a29e3e3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.8/hoist-0.1.8-linux-arm64.tar.gz"
      sha256 "45fbaa1f4594eeaea488c791a760c14806eb97aeae67454526e6fd091028a192"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.8/hoist-0.1.8-linux-x86_64.tar.gz"
      sha256 "47ffad8b16973c4d0b367813871b5e69faf46c3ea7aa0d90540b92f1da01f47b"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
