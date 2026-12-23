# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.52.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.52.1/magrathea-0.52.1-darwin-arm64.tar.gz"
      sha256 "04f4df80648b7d8f80a1fbcc29654b151ba04f4ee6d90fea2fb20972a5abd2e5"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.52.1/magrathea-0.52.1-darwin-amd64.tar.gz"
      sha256 "f1ee4d96575de2c02ce9bae8ed7da46ba94feaa01e301e0f16fab8d73af6c0de"
    end
  end

  def install
    bin.install "magrathea"
    doc.install "README.md", "doc"
  end

  def caveats
    <<~TEXT
      The device service runs as root from a copy of the binary in /Library/Magrathea/bin:
        sudo magrathea install
      After each brew upgrade, run it again. Then join the network: magrathea join <invitation>
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/magrathea version")
  end
end
