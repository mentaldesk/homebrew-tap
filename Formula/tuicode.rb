class Tuicode < Formula
  desc "Minimalist terminal code editor for working over SSH"
  homepage "https://github.com/mentaldesk/TuiCode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.34/tuicode-0.9.34-osx-arm64.tar.gz"
      sha256 "ff4ee6fad6596eadad5df49c4638241e52fc97f17a45a4c6063ddf6b5c123496"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.34/tuicode-0.9.34-linux-x64.tar.gz"
      sha256 "4c24d39352ddbbcbf6de4d1948ff87558383e69b6ab68f1eaa5f0a3b0e4e8c04"
    end
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.34/tuicode-0.9.34-linux-arm64.tar.gz"
      sha256 "7b2fe02a5176229af1c27148c2cdeaa193808b2d064f77cac000f771fbfb88b1"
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
