class Tuicode < Formula
  desc "Minimalist terminal code editor for working over SSH"
  homepage "https://github.com/mentaldesk/TuiCode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.31/tuicode-0.9.31-osx-arm64.tar.gz"
      sha256 "19ecc62a8c919f565dc08739b24d882e41410f9d108f749933d395a08ef2cab6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.31/tuicode-0.9.31-linux-x64.tar.gz"
      sha256 "b60088374c5d3b26f2b75e17acdd4e41733511f76623ff4158ff1f29fd821694"
    end
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.31/tuicode-0.9.31-linux-arm64.tar.gz"
      sha256 "3b0e0c0efc2600362492e1cfc6fc86b03525be1e48482678355b3620ca69b319"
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
