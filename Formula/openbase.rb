# SPDX-FileCopyrightText: 2026 Afterfault
# SPDX-License-Identifier: AGPL-3.0-only

# Homebrew formula for the openbase CLI. The release workflow fills in the
# version and checksums and attaches the result to each GitHub release as
# openbase.rb; copy that file to Formula/openbase.rb in a tap repository
# (packaging/homebrew/README.md).
class Openbase < Formula
  desc "Self-hosted, Browserbase-compatible browser infrastructure for AI agents"
  homepage "https://github.com/afterfault/openbase"
  version "0.3.8"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.8/openbase_darwin_arm64.tar.gz"
      sha256 "32c4e0e8d89cd8251e053b3afb09d81b3731d19d066b3b3f4116c28b6c36fecf"
    end
    on_intel do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.8/openbase_darwin_amd64.tar.gz"
      sha256 "f026dbb205466914bd2fe72162c188c5b3b56e7af67fa3f128b3b4f494b79125"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.8/openbase_linux_arm64.tar.gz"
      sha256 "4e9acd8df34ae959e6e1fdc7c7f00ae0af0a0584f9c02b243628f12108babb7e"
    end
    on_intel do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.8/openbase_linux_amd64.tar.gz"
      sha256 "1446eea359195a9823c27a2dddccd0f5318faba0d31502c5470f393732ad0579"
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
