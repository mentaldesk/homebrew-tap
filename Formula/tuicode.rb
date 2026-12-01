class Tuicode < Formula
  desc "Minimalist terminal code editor for working over SSH"
  homepage "https://github.com/mentaldesk/TuiCode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.28/tuicode-0.9.28-osx-arm64.tar.gz"
      sha256 "cc6bc5f4e56f4566a4517a1a6a8663d85507ac21be2435e86edfbc9240b37d6d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.28/tuicode-0.9.28-linux-x64.tar.gz"
      sha256 "163d9a7c9f15c6580652020ebf7cb94b2de6e56c3de3b9c2b99a23c1896dc24d"
    end
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.28/tuicode-0.9.28-linux-arm64.tar.gz"
      sha256 "c0f717de63451b527a73a69b9064418c0d57f8626f2f34fca47ba87fb11d2072"
    end
  end

  def install
    bin.install "TuiCode" => "tuicode"
  end

  def caveats
    return unless OS.mac?

    <<~EOS
      To enable native macOS shortcuts in iTerm2 (Cmd+C/V/X/Z/A, Cmd+arrows,
      Shift+Cmd+arrows), run:

        tuicode --install-terminal-integration

      Or open Settings (Ctrl+,) → Terminal Integration from inside the editor.
      Other terminals will be added as they're supported — see:
        https://github.com/mentaldesk/TuiCode/issues/40
    EOS
  end

  test do
    assert_predicate bin/"tuicode", :executable?
  end
end
