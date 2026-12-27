class Inspectvideo < Formula
  # audience: agent
  desc "Turns an online video into speech and on-screen text a model can answer from"
  homepage "https://github.com/sunfmin/inspectvideo"
  version "0.2.19"

  depends_on "ffmpeg"
  depends_on "llama.cpp"
  depends_on "whisper-cpp"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.19/inspectvideo-0.2.19-macos-arm64.tar.gz"
      sha256 "22ba81cf79a86bb212040726f12cb70a3fa44e11fefd89253331975b5c901533"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.19/inspectvideo-0.2.19-macos-x86_64.tar.gz"
      sha256 "8cfcce53d8aee52b502bd814661e20ca01dda6a5c467bcbefc4c499f13bca68c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.19/inspectvideo-0.2.19-linux-arm64.tar.gz"
      sha256 "04aa4c01de621b19876ed06964f39d413f2030ef11f358d2eaaa2458032a7c9b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.19/inspectvideo-0.2.19-linux-x86_64.tar.gz"
      sha256 "eee9d83385685dc48d67eac006193d70c681f6068ea8d280ad2b3882fdeb25a2"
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
