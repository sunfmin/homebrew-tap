class Md2json < Formula
  desc "Converts Markdown (CommonMark + GFM) to an mdast-style JSON tree"
  homepage "https://github.com/sunfmin/md2json"
  version "0.2.5"

  on_macos do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.5/md2json-darwin-amd64"
      sha256 "fd966de868b593ad316ebcede33280e2964df693d9a32944cadfc492cbc3442c"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.5/md2json-darwin-arm64"
      sha256 "aaa17bb48ce2a3f83999096cbe787d2efe4f07403e4aeae5b71cee2cb4ed037c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.5/md2json-linux-amd64"
      sha256 "ae6a9f0c12024104d8f570f5eed8802c024326e6e4bdd616dc1ee0cdbfd05a3c"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.5/md2json-linux-arm64"
      sha256 "36c0b72b98865522d7f3f69ed32ae40a3ef20f9dcfe59d97770a5a91a8e8e4f2"
    end
  end

  def install
    binary = Dir["md2json-*"].first
    bin.install binary => "md2json"
  end

  test do
    assert_match "md2json #{version}", shell_output("#{bin}/md2json -V")
  end
end
