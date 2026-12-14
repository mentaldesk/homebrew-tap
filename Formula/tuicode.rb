class Tuicode < Formula
  desc "Minimalist terminal code editor for working over SSH"
  homepage "https://github.com/mentaldesk/TuiCode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.32/tuicode-0.9.32-osx-arm64.tar.gz"
      sha256 "70580a5a981fdd5c5c1bf5e378f032a7bb4708689a9301ebedd0cd28b9ac15e3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.32/tuicode-0.9.32-linux-x64.tar.gz"
      sha256 "91f1a1154d81545cc0f182f7e8c9dbd28b9eda4ae6389f2a6e1c2dfe8ee3412b"
    end
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.32/tuicode-0.9.32-linux-arm64.tar.gz"
      sha256 "20c44a7aa0d2f285bfe144cb08f111fc58ed975d6b5123813ea8f39341c17400"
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
