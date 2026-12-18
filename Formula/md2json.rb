class Md2json < Formula
  desc "Converts Markdown (CommonMark + GFM) to an mdast-style JSON tree"
  homepage "https://github.com/sunfmin/md2json"
  version "0.2.4"

  on_macos do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.4/md2json-darwin-amd64"
      sha256 "7f7ad70e699e2c63d2c7225e3522193e97edf4f05a3e16a0ed4be05dbf82eaf6"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.4/md2json-darwin-arm64"
      sha256 "6c55f5249f5ffb2671236af15f5df166fe9d52db5583edd11d8658b3ef3f158d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.4/md2json-linux-amd64"
      sha256 "4197188ae47ca40664fecf964eec416b7f1b2777df1fe950f74b9e34c8aeca84"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.4/md2json-linux-arm64"
      sha256 "c4d1743b4361bcdb74133ad8236e54a0abd1c15d72961b7c08b7d4e556d1e658"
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
