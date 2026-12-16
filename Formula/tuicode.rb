class Tuicode < Formula
  desc "Minimalist terminal code editor for working over SSH"
  homepage "https://github.com/mentaldesk/TuiCode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.33/tuicode-0.9.33-osx-arm64.tar.gz"
      sha256 "0647c6ff21b61dad0927d97827dc25c173166a98467f0fb8e80a10082add19f8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.33/tuicode-0.9.33-linux-x64.tar.gz"
      sha256 "02c0af44d472adad4ae9111348d7d63158f1b0e1714932638ecdb19675a3baf6"
    end
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.33/tuicode-0.9.33-linux-arm64.tar.gz"
      sha256 "076bf390b97b56ec8024d7d2cc397be830e8f448ffa18a529b0d9cb34c5a973f"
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
