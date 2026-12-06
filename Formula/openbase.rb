# SPDX-FileCopyrightText: 2026 Afterfault
# SPDX-License-Identifier: AGPL-3.0-only

# Homebrew formula for the openbase CLI. The release workflow fills in the
# version and checksums and attaches the result to each GitHub release as
# openbase.rb; copy that file to Formula/openbase.rb in a tap repository
# (packaging/homebrew/README.md).
class Openbase < Formula
  desc "Self-hosted, Browserbase-compatible browser infrastructure for AI agents"
  homepage "https://github.com/afterfault/openbase"
  version "0.3.2"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.2/openbase_darwin_arm64.tar.gz"
      sha256 "d50c903c4db8c19347b686f8c1f6c7393ad9b55811edad5de8295f5d7c0a2c54"
    end
    on_intel do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.2/openbase_darwin_amd64.tar.gz"
      sha256 "c9ca2b9515e0d868a6b7eb00cd396500f53076414d7f045839adb2377964f82a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.2/openbase_linux_arm64.tar.gz"
      sha256 "9559fe46a8b99efa0ec7848c48b8a5322862118d288a2576869c433e48ad8875"
    end
    on_intel do
      url "https://github.com/afterfault/openbase/releases/download/v0.3.2/openbase_linux_amd64.tar.gz"
      sha256 "fc981b3b77411a39bfea73e68c7790a42a23b386f249293cb35550066a539b2f"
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
