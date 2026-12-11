class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.81"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.81/hoist-0.1.81-macos-universal.tar.gz"
    sha256 "b61ee25605aeecd04ced30b6a04f7ee4497153b6c8225f68df2521cfa372b77a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.81/hoist-0.1.81-linux-arm64.tar.gz"
      sha256 "88a5ede14d7c97403ca299d9c01ed80fe41a882c58b12974447290e5d75d8c4e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.81/hoist-0.1.81-linux-x86_64.tar.gz"
      sha256 "c711f6ea3af61923b358589413eb01b66124b07a000f528956c5db57db46e7d9"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
