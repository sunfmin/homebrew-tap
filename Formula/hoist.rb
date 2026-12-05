class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.5"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.5/hoist-0.1.5-macos-universal.tar.gz"
    sha256 "5469ac6805a20b2cf318b69dfde1a980eaa27ae828d5fd6736f76c655af7b959"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.5/hoist-0.1.5-linux-arm64.tar.gz"
      sha256 "6b5f059c68ccaafe8c358cf867bc3f6217fa863e41b29af8ae397acb7d3f4de0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.5/hoist-0.1.5-linux-x86_64.tar.gz"
      sha256 "3a4c41fbfbb7875f1eebf669dc32926e3b380886da3d20a0acd9303a702cf014"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
