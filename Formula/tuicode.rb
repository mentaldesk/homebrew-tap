class Tuicode < Formula
  desc "Minimalist terminal code editor for working over SSH"
  homepage "https://github.com/mentaldesk/TuiCode"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.29/tuicode-0.9.29-osx-arm64.tar.gz"
      sha256 "17f896ed6a1a908937636661a73f1b07499730bd363f776f21fbc0f5ef0884d2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.29/tuicode-0.9.29-linux-x64.tar.gz"
      sha256 "7b78b636da64300847e6acc655f1de0c0cccb9be2d4743b6d9bcf0900acb1380"
    end
    on_arm do
      url "https://github.com/mentaldesk/TuiCode/releases/download/v0.9.29/tuicode-0.9.29-linux-arm64.tar.gz"
      sha256 "8fe4f2157877b5c32aee55ab2d8d8d458242902a8236c84764f370d3593012a1"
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
