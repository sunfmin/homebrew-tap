class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.19"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.19/hoist-0.1.19-macos-universal.tar.gz"
    sha256 "1d8997615c9184aa9cc75e934cf4a95f92a2e290d90e42b83354cf6754927ad6"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.19/hoist-0.1.19-linux-arm64.tar.gz"
      sha256 "36b8e43ae92414e3ad37d53f075e69ed59b62119b733027e0734b59004aa2f0f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.19/hoist-0.1.19-linux-x86_64.tar.gz"
      sha256 "9c94398778c65bab359ec840bbb235f485ae7102629c2d19fc9d224c5a51d47e"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
