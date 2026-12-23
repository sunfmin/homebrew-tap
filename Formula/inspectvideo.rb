class Inspectvideo < Formula
  # audience: agent
  desc "Turns an online video into speech and on-screen text a model can answer from"
  homepage "https://github.com/sunfmin/inspectvideo"
  version "0.2.16"

  depends_on "ffmpeg"
  depends_on "llama.cpp"
  depends_on "whisper-cpp"
  depends_on "yt-dlp"

  on_macos do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.16/inspectvideo-0.2.16-macos-arm64.tar.gz"
      sha256 "e31c692e79b3999ce81da9631d440346901a82dbd1fcf6afc43ee94af48052e9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.16/inspectvideo-0.2.16-macos-x86_64.tar.gz"
      sha256 "47276982536c8eb1955698f928815c37f0cf08f850a2b459794fcff37f2c4fc1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.16/inspectvideo-0.2.16-linux-arm64.tar.gz"
      sha256 "9b3715a9b6511ad6e93e3f074de5ee60ba3a4b0cad5c095c336df6f8d38e3e7a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/inspectvideo-v0.2.16/inspectvideo-0.2.16-linux-x86_64.tar.gz"
      sha256 "4be6dba78ac263578c64b5e40b2f00cfad39cd929fb043bc4a2933b113f4ebb6"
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
