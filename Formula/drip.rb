class Drip < Formula
  desc "Scriptable notifications from the Mac notch"
  homepage "https://github.com/jrnxf/drip"
  url "https://github.com/jrnxf/drip/releases/download/v0.2.0/drip-0.2.0-universal-apple-darwin.tar.gz"
  sha256 "45f51e2cd16f2bda487b4b4ca9863fe1945db75f1f5a95a30e4ad44978277378"
  license "MIT"
  head "https://github.com/jrnxf/drip.git", branch: "main"

  depends_on macos: :ventura

  def install
    if build.head?
      system "swift", "build", "--disable-sandbox", "-c", "release"
      bin.install ".build/release/drip"
    else
      # A release is one archive holding a universal binary, for Apple silicon and Intel.
      bin.install "drip"
      # The man page, once the archive holds one: releases before it do not.
      man1.install "drip.1" if File.exist?("drip.1")
    end
    # zsh, bash and fish completions, which drip prints itself: `drip --generate-completion-script zsh`.
    generate_completions_from_executable(bin/"drip", "--generate-completion-script")
    # The notices for what drip bundles, which must ship with every copy. brew keeps LICENSE and
    # README.md on its own, but not this.
    prefix.install "THIRD_PARTY.md"
  end

  def caveats
    <<~EOS
      Run `drip ok "hello"` to see your first card.

      When a coding agent needs you, a card comes from the notch.
      For Claude Code, Codex or Gemini CLI, add the permission-cards recipe:
        https://github.com/jrnxf/drip/blob/main/recipes/permission-cards/README.md
    EOS
  end

  test do
    assert_match(/\d+\.\d+\.\d+/, shell_output("#{bin}/drip --version"))
    assert_match "#compdef drip", (zsh_completion/"_drip").read
  end
end
