# frozen_string_literal: true

# A terminal board over agentcron: a repository's skills as schedules, live runs and tickets.
class Wttr < Formula
  desc "Terminal kanban over agentcron: schedules, live agent runs and tickets"
  homepage "https://github.com/wesselhuising/wttr"
  url "https://github.com/wesselhuising/wttr/archive/refs/tags/v0.11.0.tar.gz"
  sha256 "d783effcfa93814a57c58ddf3ecd26402848bd8f4937e81aef89df643886e4c8"
  license "MIT"

  # agentcron from this tap: frozen at the audited version (see Formula/agentcron.rb).
  depends_on "python@3.13"
  depends_on "wesselhuising/tap/agentcron"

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
      wttr installed agentcron with it, pinned to the version wttr was audited against.
      Start agentcron's service after wttr, so runs can find it:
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
