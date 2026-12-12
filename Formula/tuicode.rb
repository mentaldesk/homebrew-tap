class Tuicode < Formula
  desc "Minimalist terminal code editor for working over SSH"
  homepage "https://github.com/mentaldesk/TuiCode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.30/tuicode-0.9.30-osx-arm64.tar.gz"
      sha256 "bd0d0303e7ee3b3980bc3d426c54c2e8e50a8caac2eac2ee67d781b57ca73e81"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.30/tuicode-0.9.30-linux-x64.tar.gz"
      sha256 "499946dbc9b7a400f65b8498308572bf6008b009c538fb7cf8598fabdf2babc3"
    end
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.30/tuicode-0.9.30-linux-arm64.tar.gz"
      sha256 "3ff657ab156fe8fb030e5611e0b8f7e7a447d2bc3d9cfb96cdeb3ec2c29d315e"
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
