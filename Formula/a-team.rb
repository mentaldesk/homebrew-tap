class ATeam < Formula
  desc "Lead and Dev team of Claude agents that works a repo through its GitHub Project"
  homepage "https://github.com/mentaldesk/a-team"
  license "MIT"

  depends_on "gh"
  depends_on "jq"
  uses_from_macos "sqlite"

  on_macos do
    on_arm do
      url "https://github.com/mentaldesk/a-team/releases/download/v0.3.34/a-team-0.3.34-osx-arm64.tar.gz"
      sha256 "35e56e8dddf8deb2cfe42e87da4d829044422dc10968fcef887c8e4fda8c0ba4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mentaldesk/a-team/releases/download/v0.3.34/a-team-0.3.34-linux-x64.tar.gz"
      sha256 "4f6a6508279391a645ac946a5dbc43915f5105b24b3f2efc11eb4e79675dea9a"
    end
    on_arm do
      url "https://github.com/mentaldesk/a-team/releases/download/v0.3.34/a-team-0.3.34-linux-arm64.tar.gz"
      sha256 "013b454fb9c0552d4580fbbb9ed7032d52d11742f52d00b0b0dedc51a221370d"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/a-team"
  end

  def caveats
    <<~EOS
      The agents run in Claude Code, which needs to be installed and logged in:
        https://docs.anthropic.com/en/docs/claude-code

      Add a team by copying the example into your config folder:
        mkdir -p ~/.config/a-team/teams
        cp #{opt_libexec}/examples/team.json ~/.config/a-team/teams/<name>.json
      then run `a-team install` to start the dispatcher.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/a-team version")
  end
end
