# frozen_string_literal: true

# agentcron, frozen at the version wttr was audited against.
#
# This is a copy of contractorkeith/tap's formula, pinned on purpose: wttr runs your agents
# through agentcron, so a new agentcron release only reaches wttr users after it is audited
# and this file is changed by hand. The bump workflow never touches it.
#
# Audit of v0.1.0 (2026-12-30): source at commit f3a704bf13a973f0670a3d7005d47d34c7f20b53
# reviewed (no network code of its own, MCP over stdio only, no hidden or encoded code, no
# permission-bypass flags), every module verified against the Go checksum database, and all
# four release binaries rebuilt from that commit with Go 1.27.3 and the release workflow's
# flags: each one byte-for-byte identical to the published binary.
class Agentcron < Formula
  desc "Local agent scheduler with CLI, daemon, MCP server and TUI"
  homepage "https://github.com/ContractorKeith/agentcron"
  version "0.1.0"
  license "MIT"

  livecheck do
    skip "Pinned to the audited version; update by hand after a new audit"
  end

  on_macos do
    on_arm do
      url "https://github.com/ContractorKeith/agentcron/releases/download/v#{version}/agentcron_v#{version}_darwin_arm64.tar.gz"
      sha256 "2a94d488ec09042a84050a5706afb3623e3e72b356b5c19600bb2349d02c829b"
    end
    on_intel do
      url "https://github.com/ContractorKeith/agentcron/releases/download/v#{version}/agentcron_v#{version}_darwin_amd64.tar.gz"
      sha256 "8a6d26a0858f24a0c0873dfd8153dcb345c3efdb27a012d88fe4038c4af6b01d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ContractorKeith/agentcron/releases/download/v#{version}/agentcron_v#{version}_linux_arm64.tar.gz"
      sha256 "78a93021c057f6da99fcae5384a04cd46c47df6fdfed0c32127bab14226be948"
    end
    on_intel do
      url "https://github.com/ContractorKeith/agentcron/releases/download/v#{version}/agentcron_v#{version}_linux_amd64.tar.gz"
      sha256 "f0a01ed28b7c31ee5d67ae221516ea164cf1a3a3ba61e3295211e1a613128e52"
    end
  end

  def install
    bin.install "agentcron"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentcron version")
  end
end
