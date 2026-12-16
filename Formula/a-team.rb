class ATeam < Formula
  desc "Lead and Dev team of Claude agents that works a repo through its GitHub Project"
  homepage "https://github.com/mentaldesk/a-team"
  license "MIT"

  depends_on "gh"
  depends_on "jq"
  uses_from_macos "sqlite"

  on_macos do
    on_arm do
      url "https://github.com/mentaldesk/a-team/releases/download/v0.3.36/a-team-0.3.36-osx-arm64.tar.gz"
      sha256 "cea0035dcc5ea32e37d479044db68288f881aecb3eef0a32fd59f989204f1cf2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mentaldesk/a-team/releases/download/v0.3.36/a-team-0.3.36-linux-x64.tar.gz"
      sha256 "820af7dcd8904ce258a2a840a1370d0f644f0948496694121006580b366e5d39"
    end
    on_arm do
      url "https://github.com/mentaldesk/a-team/releases/download/v0.3.36/a-team-0.3.36-linux-arm64.tar.gz"
      sha256 "adc0971ea1d3b9d486aa5155868bc807ae2d1e74b943d9e94bf1bfae2f7db9ab"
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
