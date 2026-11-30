# Rendered by scripts/render-formula.sh on each release (ADR 022, R5); edit the template, not the tap.
class Equori < Formula
  desc "Self-hosted personal finance manager"
  homepage "https://github.com/andrelopes-code/equori"
  version "0.1.7-rc.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.7-rc.1/equori_0.1.7-rc.1_darwin_arm64.tar.gz"
      sha256 "e7116d98495834a55340223118c4ba3900b27444d5b43bfa0d00ad95b1207c89"
    end
    on_intel do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.7-rc.1/equori_0.1.7-rc.1_darwin_amd64.tar.gz"
      sha256 "eafa62f31834026f309e0b1451d42d63f9697907f9d35feeecfe21b22c8f4200"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.7-rc.1/equori_0.1.7-rc.1_linux_arm64.tar.gz"
      sha256 "aed1b75bbe7d476b016f1a02183cf9cda4b5c525c8e84f0c6a6374bb6d057bb2"
    end
    on_intel do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.7-rc.1/equori_0.1.7-rc.1_linux_amd64.tar.gz"
      sha256 "ff9cd2f55c98499a18399c307bf6dfcb12405f1acef505c077afdff713b448e1"
    end
  end

  depends_on "postgresql@18"

  def install
    libexec.install "equori"
    (bin/"equori").write_env_script libexec/"equori", EQUORI_POSTGRES_BIN: Formula["postgresql@18"].opt_bin
  end

  service do
    run [opt_bin/"equori", "serve"]
    environment_variables EQUORI_HTTP_ADDR: "127.0.0.1:8080"
    keep_alive true
    log_path var/"log/equori.log"
    error_log_path var/"log/equori.log"
  end

  def caveats
    <<~EOS
      Start equori in the background:
        brew services start equori
      Create the first user:
        equori user create --email you@example.com --language <code> --region <country> --admin
      Then open http://127.0.0.1:8080

      Data, backups, secret.key and settings (equori.env) live in
        ~/Library/Application Support/equori   on macOS
        ~/.local/share/equori                  on Linux
      Back up secret.key apart from the backups: equori secrets key prints it.
    EOS
  end

  test do
    assert_match "postgresql >= 18", shell_output("#{bin}/equori version")
  end
end
