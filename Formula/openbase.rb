# SPDX-FileCopyrightText: 2026 Afterfault
# SPDX-License-Identifier: AGPL-3.0-only

# Homebrew formula for the openbase CLI. The release workflow fills in the
# version and checksums and attaches the result to each GitHub release as
# openbase.rb; copy that file to Formula/openbase.rb in a tap repository
# (packaging/homebrew/README.md).
class Openbase < Formula
  desc "Self-hosted, Browserbase-compatible browser infrastructure for AI agents"
  homepage "https://github.com/afterfault/openbase"
  version "0.3.1"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.1/openbase_darwin_arm64.tar.gz"
      sha256 "710ffe922ec4eacf81eeae1fd97733c8b0429849eb021d2d241df7882d18c763"
    end
    on_intel do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.1/openbase_darwin_amd64.tar.gz"
      sha256 "25f63926684773539349591d0a33980daae8393e435309ed6a11e38dcbe96062"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.1/openbase_linux_arm64.tar.gz"
      sha256 "6e08629ae512e6cb1af689a77e132a7b1e8ef17d0f5eb067fcf19365a2dca789"
    end
    on_intel do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.1/openbase_linux_amd64.tar.gz"
      sha256 "4bfc85f61aa941dc725179395cec2ebb73d4f0492d3ad36f618df8a114d2d4e3"
    end
  end

  def install
    bin.install "openbase"
  end

  def caveats
    <<~EOS
      Try immediately with zero Docker (uses a browser already on this machine):
        openbase connect claude-code --local   # or codex, cursor, gemini-cli, opencode, ...

      Or start the full self-hosted stack (needs Docker: Docker Desktop, OrbStack or colima):
        openbase up
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/openbase version")
  end
end
