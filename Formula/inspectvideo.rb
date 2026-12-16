class Inspectvideo < Formula
  # audience: agent
  desc "Turns an online video into speech and on-screen text a model can answer from"
  homepage "https://github.com/sunfmin/inspectvideo"
  version "0.2.11"

  depends_on "ffmpeg"
  depends_on "llama.cpp"
  depends_on "whisper-cpp"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.11/inspectvideo-0.2.11-macos-arm64.tar.gz"
      sha256 "77cb48226b38a05fcbef5bbe6b6375d598aa8edf114e9da3266e056eff3970e5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.11/inspectvideo-0.2.11-macos-x86_64.tar.gz"
      sha256 "485490204dcc0f97860de1ddca7328c3eb78ee16b257290d26681530f051261d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.11/inspectvideo-0.2.11-linux-arm64.tar.gz"
      sha256 "bf7b8f1cf69bc5b04825c2a2f33411c06669fef8c8b58274de0234258bc56b38"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.11/inspectvideo-0.2.11-linux-x86_64.tar.gz"
      sha256 "524445717203d8f539b34a3bb169fedfbaec48723cf9f77be140562eb7d49660"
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
