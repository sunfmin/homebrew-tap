class Md2json < Formula
  desc "Converts Markdown (CommonMark + GFM) to an mdast-style JSON tree"
  homepage "https://github.com/sunfmin/md2json"
  version "0.2.1"

  on_macos do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.1/md2json-darwin-amd64"
      sha256 "d9ce98d655d6fadbe0da55f355f81545bf8cd0ac18588781715e3090c528c006"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.1/md2json-darwin-arm64"
      sha256 "78b1e96a3f68a22bd9e5e717d2e67381810c835ace481e2a3839728163242735"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.1/md2json-linux-amd64"
      sha256 "01a28f3f274f2ac41feb8c7d60490f4697af9ebf5f3b91e3611f8cebab8a4ec6"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.1/md2json-linux-arm64"
      sha256 "29fb6c9ca51885dc74962292991976ba873b67494a3799ae9357da160fbfcee2"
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
