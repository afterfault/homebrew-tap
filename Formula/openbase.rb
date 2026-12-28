# SPDX-FileCopyrightText: 2026 Afterfault
# SPDX-License-Identifier: AGPL-3.0-only

# Homebrew formula for the openbase CLI. The release workflow fills in the
# version and checksums and attaches the result to each GitHub release as
# openbase.rb; copy that file to Formula/openbase.rb in a tap repository
# (packaging/homebrew/README.md).
class Openbase < Formula
  desc "Self-hosted, Browserbase-compatible browser infrastructure for AI agents"
  homepage "https://github.com/afterfault/openbase"
  version "0.3.9"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.9/openbase_darwin_arm64.tar.gz"
      sha256 "6eedca0ba603c96f5c950e5b510ea268d9e5bfa84d4af0eace102abf5f65b063"
    end
    on_intel do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.9/openbase_darwin_amd64.tar.gz"
      sha256 "bb26bc43b482e059ca54dcf778fae75014b2e47b526f7ba8f7127f823be68350"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.9/openbase_linux_arm64.tar.gz"
      sha256 "f61513bcfde5b4f845b5659d4489d24e445afd8706ca905a9e3625559f9eb0c7"
    end
    on_intel do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.9/openbase_linux_amd64.tar.gz"
      sha256 "547443d2e6b5c70bae1467d5e1423cd490032aa521d4a460dbe6380ff95242b8"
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
