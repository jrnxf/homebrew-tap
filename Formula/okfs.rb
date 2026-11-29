class Okfs < Formula
  desc "Web file browser: run it in a folder and flip through every file inside"
  homepage "https://github.com/jrnxf/okfs"
  license "MIT"

  head do
    url "https://github.com/jrnxf/okfs.git", branch: "main"

    # build.rs builds the page in ui/ with bun before cargo embeds it
    depends_on "oven-sh/bun/bun" => :build
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/jrnxf/okfs/releases/download/v0.1.0-pre.38/okfs-0.1.0-pre.38-aarch64-apple-darwin.tar.gz"
      sha256 "01682216ada3ef77fa6d02388d65b861c6566745008a4eded27d3968cd0770af"
    end
    on_intel do
      url "https://github.com/jrnxf/okfs/releases/download/v0.1.0-pre.38/okfs-0.1.0-pre.38-x86_64-apple-darwin.tar.gz"
      sha256 "2dd0efa79c41cd2a9351bcbca9a78e19aa03915de71a8106828162039da69f51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jrnxf/okfs/releases/download/v0.1.0-pre.38/okfs-0.1.0-pre.38-aarch64-unknown-linux-musl.tar.gz"
      sha256 "68f09d6422c95400fff31c944d78e1e6729881187b4e03f9fea8be0386b78676"
    end
    on_intel do
      url "https://github.com/jrnxf/okfs/releases/download/v0.1.0-pre.38/okfs-0.1.0-pre.38-x86_64-unknown-linux-musl.tar.gz"
      sha256 "594de70c65d776b9b75f3bece96723a1b4822869cd4dd062faa5809ce684b2cd"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
      generate_completions_from_executable(bin/"okfs", "completions")
      (man1/"okfs.1").write Utils.safe_popen_read(bin/"okfs", "manpage")
    else
      # A release is one archive per system and architecture, holding a static binary, its shell
      # completions and its man page.
      bin.install "okfs"
      bash_completion.install "completions/okfs.bash" => "okfs"
      zsh_completion.install "completions/_okfs"
      fish_completion.install "completions/okfs.fish"
      man1.install "okfs.1"
    end
  end

  test do
    assert_match(/okfs \d+\.\d+\.\d+/, shell_output("#{bin}/okfs --version"))
  end
end
