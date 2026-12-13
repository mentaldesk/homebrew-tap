class ATeam < Formula
  desc "Lead and Dev team of Claude agents that works a repo through its GitHub Project"
  homepage "https://github.com/mentaldesk/a-team"
  license "MIT"

  depends_on "gh"
  depends_on "jq"
  uses_from_macos "sqlite"

  on_macos do
    on_arm do
      url "https://github.com/mentaldesk/a-team/releases/download/v0.3.35/a-team-0.3.35-osx-arm64.tar.gz"
      sha256 "6dd8696de2e7606a7e1243cdb640d2f61dc3a8586a834db7f2e56b2f731204bc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/mentaldesk/a-team/releases/download/v0.3.35/a-team-0.3.35-linux-x64.tar.gz"
      sha256 "c01820a22563161506bd94e7cad79ab4cb694583649d95be3e39dc95c841ad34"
    end
    on_arm do
      url "https://github.com/mentaldesk/a-team/releases/download/v0.3.35/a-team-0.3.35-linux-arm64.tar.gz"
      sha256 "fc0e7e7b2457c8f7c02c0dcd51eafa654131c8fc95800e6f084fff4579a0c067"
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
