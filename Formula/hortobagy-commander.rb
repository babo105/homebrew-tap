class HortobagyCommander < Formula
  desc "Two panel file manager that works like the DOS classic"
  homepage "https://github.com/babo105/hortobagy-commander"
  url "https://github.com/babo105/hortobagy-commander/releases/download/v1.0f/hortobagy-commander-1.0f-macos-universal.zip"
  version "1.0f"
  sha256 "6a1e1eb5a97e1cb0be712464e1a5fca6e6c929e31b0fb174b5604f7258849328"
  license "GPL-3.0-or-later"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+[a-z]?)$/i)
    strategy :github_latest
  end

  depends_on :macos

  def install
    # The programs look for the plugins beside themselves, also when they are started through a link.
    libexec.install "hc", "plugins"
    bin.install_symlink libexec/"hc"
    prefix.install "Hortobagy Commander.app"
    bin.write_exec_script prefix/"Hortobagy Commander.app/Contents/MacOS/hc-gui"
    doc.install "README.hu.md", "THIRD-PARTY.txt"
  end

  def caveats
    <<~EOS
      hc runs in the terminal, hc-gui in its own window.
      To have the window version among the applications, too:
        ln -sf "#{opt_prefix}/Hortobagy Commander.app" /Applications/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hc --version")
    assert_path_exists libexec/"plugins/pdf.wasm"
    system "codesign", "--verify", "--deep", prefix/"Hortobagy Commander.app"
  end
end
