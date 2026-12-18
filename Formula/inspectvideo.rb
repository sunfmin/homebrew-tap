class Inspectvideo < Formula
  # audience: agent
  desc "Turns an online video into speech and on-screen text a model can answer from"
  homepage "https://github.com/sunfmin/inspectvideo"
  version "0.2.12"

  depends_on "ffmpeg"
  depends_on "llama.cpp"
  depends_on "whisper-cpp"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.12/inspectvideo-0.2.12-macos-arm64.tar.gz"
      sha256 "319c0e1a1010374f3f2301916842426c7f03ccc66a48841203a0f2cce7648f4c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.12/inspectvideo-0.2.12-macos-x86_64.tar.gz"
      sha256 "574e6ad059a740534b98afd5ece49b8df3e3ee5854667c2a0b1e10755e577988"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.12/inspectvideo-0.2.12-linux-arm64.tar.gz"
      sha256 "eb1a31094bc97f5097e7b96d1534944a687c5139a171889a1d40f306b081dd41"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.12/inspectvideo-0.2.12-linux-x86_64.tar.gz"
      sha256 "e5d4605ae8dd0849b2422b1dca9b4bbb77575dc30f084321c827517f0af992fb"
    end
  end

  def install
    bin.install "inspectvideo"
  end

  def caveats
    <<~EOS
      inspectvideo downloads no model weights: each must be in the Hugging
      Face cache before a Video is processed, fetched once (~11GB) with
      `hf download`. Get the Hugging Face CLI, then run
        brew install hf
        inspectvideo doctor
      doctor names the exact `hf download <repo> <file>` line of every
      model that is missing.
    EOS
  end

  test do
    assert_equal "inspectvideo #{version}", shell_output("#{bin}/inspectvideo --version").strip
  end
end
