# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.42.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.42.0/magrathea-0.42.0-darwin-arm64.tar.gz"
      sha256 "b653d6419d7438e014d9bf39be7ce7a7f4a2901f8dbbc2051775a05dc0dc48d4"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.42.0/magrathea-0.42.0-darwin-amd64.tar.gz"
      sha256 "a628bd8132e12981707daa774f0947db28ffe38b323ddc5e56153712d5dea790"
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
