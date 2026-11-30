class Tuicode < Formula
  desc "Minimalist terminal code editor for working over SSH"
  homepage "https://github.com/mentaldesk/TuiCode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.27/tuicode-0.9.27-osx-arm64.tar.gz"
      sha256 "6def7f1f5e6b6cd5a43ff6a4447a63272bb0038671b1da0c692fc5cd49836983"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.27/tuicode-0.9.27-linux-x64.tar.gz"
      sha256 "773a7ec9045f6383e3eea62fb692bda84aa5aa7d6059af95a5423fb5f229e59f"
    end
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.27/tuicode-0.9.27-linux-arm64.tar.gz"
      sha256 "ed246e992709e43da2f713cc9fefc14436df48e4e11b817cb6f6455d825fa47b"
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
