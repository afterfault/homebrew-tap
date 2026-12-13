# SPDX-FileCopyrightText: 2026 Afterfault
# SPDX-License-Identifier: AGPL-3.0-only

# Homebrew formula for the openbase CLI. The release workflow fills in the
# version and checksums and attaches the result to each GitHub release as
# openbase.rb; copy that file to Formula/openbase.rb in a tap repository
# (packaging/homebrew/README.md).
class Openbase < Formula
  desc "Self-hosted, Browserbase-compatible browser infrastructure for AI agents"
  homepage "https://github.com/afterfault/openbase"
  version "0.3.7"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.7/openbase_darwin_arm64.tar.gz"
      sha256 "9c70016b5c6b65c944a9150755d19863cab56b50c86b20448d42db7662637dd8"
    end
    on_intel do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.7/openbase_darwin_amd64.tar.gz"
      sha256 "c044a8fbac5e622e33a35dd7d0a891bceb77453a1148de74c540f0e1d6598847"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.7/openbase_linux_arm64.tar.gz"
      sha256 "cae82492751b092ebb4105d88b2fecc8e9a350924a94361cdbe47a85e9fb190e"
    end
    on_intel do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.7/openbase_linux_amd64.tar.gz"
      sha256 "8e6f633e7c18bb5b31b9dfaa78a55b5c0ec44e1e5089b6119eae9447aaf4b7a4"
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
