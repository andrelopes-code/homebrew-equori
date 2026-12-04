# Rendered by scripts/render-formula.sh on each release (ADR 022, R5); edit the template, not the tap.
class Equori < Formula
  desc "Self-hosted personal finance manager"
  homepage "https://github.com/andrelopes-code/equori"
  version "0.1.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.8/equori_0.1.8_darwin_arm64.tar.gz"
      sha256 "aef8cf79e7d8d7d39559fc78372b47be24d46da0a8efc9615e6c8bff354ee61a"
    end
    on_intel do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.8/equori_0.1.8_darwin_amd64.tar.gz"
      sha256 "78b07cd2f01c3766ae2ea21be302896a1da79fecd1e21505b20b7db793bd5ff2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.8/equori_0.1.8_linux_arm64.tar.gz"
      sha256 "5ca2eba31cb607ccb658c5b2c07bb89f241056917eadae9a2e370ca9a9ba05d1"
    end
    on_intel do
      url "https://github.com/andrelopes-code/equori/releases/download/v0.1.8/equori_0.1.8_linux_amd64.tar.gz"
      sha256 "1e73511bc87e4ce8d7b6e6ac16259718731039df74deb539362d87ab2f21eaf1"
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
