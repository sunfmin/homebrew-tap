class Md2json < Formula
  desc "Converts Markdown (CommonMark + GFM) to an mdast-style JSON tree"
  homepage "https://github.com/sunfmin/md2json"
  version "0.2.8"

  on_macos do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.8/md2json-darwin-amd64"
      sha256 "628d32ed1b8c3f45580d3a6022908eb533c9ae8af60e036ff6eac94464e6976b"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.8/md2json-darwin-arm64"
      sha256 "c10e9a58192cc7198b0368fc21baffd14b770cce0540714be81c307c02b8839e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.8/md2json-linux-amd64"
      sha256 "c6996de8393406573b7b1e0af304a661a07e57bdcf2932ec7e069c4c834c3399"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.8/md2json-linux-arm64"
      sha256 "51fe610aec2b294a816df1ac4e74eb0580edb40e6347d44bf1d485afdc19a4ad"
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
