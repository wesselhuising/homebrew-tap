# frozen_string_literal: true

# A terminal board over agentcron: a repository's skills as schedules, live runs and tickets.
class Wttr < Formula
  desc "Terminal kanban over agentcron: schedules, live agent runs and tickets"
  homepage "https://github.com/wesselhuising/wttr"
  url "https://github.com/wesselhuising/wttr/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "19232618fc1843d7760c14d14f728343cb004b5c98fa5cf10892b4fa2b7b68fa"
  license "MIT"

  # agentcron comes from its own tap, which Homebrew no longer taps on its own for a
  # dependency: install both in one line, see the caveats and the README.
  depends_on "python@3.13"

  def install
    # Standard library only: the package is copied as is, nothing to build or download.
    libexec.install "src/wttr"
    python = Formula["python@3.13"].opt_bin/"python3.13"
    (bin/"wttr").write <<~PYTHON
      #!#{python} -I
      import sys
      sys.path.insert(0, "#{libexec}")
      from wttr.cli import main
      sys.exit(main())
    PYTHON
  end

  def caveats
    <<~EOS
      wttr runs on agentcron. If you do not have it yet:
        brew install contractorkeith/tap/agentcron
      Then install agentcron's service after wttr, so runs can find it:
        agentcron service install
    EOS
  end

  test do
    assert_match "wttr #{version}", shell_output("#{bin}/wttr --version")
    ENV["WTTR_DB"] = testpath/"board.db"
    system bin/"wttr", "add", "brew test", "--project", "brew"
    assert_match "brew test", shell_output("#{bin}/wttr list")
  end
end
