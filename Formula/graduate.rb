class Graduate < Formula
  desc "The graduate binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/graduate"
  version "0.1.58"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.58/graduate-0.1.58-macos-universal.tar.gz"
    sha256 "eae86fcc62eb5930dda49c81ca86618a23cb438d1206953cf397404929738292"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.58/graduate-0.1.58-linux-arm64.tar.gz"
      sha256 "fbef2f479ec84ccc8ba6b6f79238df8880f1aef337ef58abdc822f22ee4b4b78"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/graduate-v0.1.58/graduate-0.1.58-linux-x86_64.tar.gz"
      sha256 "a6dc320e368662485b3737c8c8f8833cc9ac363d0e9a2509278aeb5fc8940585"
    end
  end

  def install
    bin.install "graduate"
  end

  test do
    assert_equal "graduate #{version}", shell_output("#{bin}/graduate --version").strip
  end
end
