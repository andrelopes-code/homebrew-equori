# Rendered by scripts/render-formula.sh on each release (ADR 022, R5); edit the template, not the tap.
class Equori < Formula
  desc "Self-hosted personal finance manager"
  homepage "https://github.com/andrelopes-code/equori"
  version "0.1.6-rc.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.6-rc.3/equori_0.1.6-rc.3_darwin_arm64.tar.gz"
      sha256 "f2ed82921f3b106809341d61b021f24669d305ea82142d091bbf30e1058156ff"
    end
    on_intel do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.6-rc.3/equori_0.1.6-rc.3_darwin_amd64.tar.gz"
      sha256 "7dda2231a6aa35e9a92e3d0cbe946c83864e8794f39bfd32f5ca5db4d31e764f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.6-rc.3/equori_0.1.6-rc.3_linux_arm64.tar.gz"
      sha256 "ba4174181a8d1a87a3430997966126cb47807e11115f9a626b4c6a71361ab320"
    end
    on_intel do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.6-rc.3/equori_0.1.6-rc.3_linux_amd64.tar.gz"
      sha256 "3db7ee6052ff02876cfed0dcbc19a5729e642ee7ada50a948ff7e24e251b087f"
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
