# Copyright (C) 2026 longtimeno-c
# SPDX-License-Identifier: GPL-3.0-or-later
# driftwire, the Driftwire command line (https://github.com/longtimeno-c/mediaviewer, docs/design/28-driftwire.md).
# Written by that repository's release workflow (tools/package/homebrew_formula.py)
# for each stable release; an edit here is replaced by the next one.
class Driftwire < Formula
  desc "Send files to a computer nearby, or anywhere with a code, from a terminal"
  homepage "https://github.com/longtimeno-c/mediaviewer"
  url "https://github.com/longtimeno-c/mediaviewer/releases/download/v0.1.48/driftwire-0.1.48-macos-universal.tar.gz"
  version "0.1.48"
  sha256 "54d3bad4e2c79366eeedfdb9a57e0a10567e441d72200ebf33aa92d7d27d58fe"
  license "GPL-3.0-or-later"

  depends_on macos: :sonoma

  def install
    bin.install "driftwire"
    man1.install "driftwire.1"
    # The notices of what is linked in (libsodium, BLAKE3, FTXUI, the BIP-39
    # list), where driftwire.1's COPYRIGHT section points.
    prefix.install "COPYRIGHT.txt"
  end

  def caveats
    <<~EOS
      driftwire shows this Mac to computers nearby while it runs. If the macOS
      firewall is on, the first time it listens macOS asks whether to accept
      incoming connections: allow them, or nothing nearby can send to this Mac.
      Sending needs Driftwire open on the other computer: MediaViewer's Driftwire
      window, or driftwire in a terminal there.
    EOS
  end

  test do
    assert_equal "driftwire #{version}", shell_output("#{bin}/driftwire --version").strip
  end
end
