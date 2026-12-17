class Thokr < Formula
  desc "sleek typing tui with visualized results and historical logging"
  homepage "https://github.com/jrnxf/thokr"
  license "MIT"

  head do
    url "https://github.com/jrnxf/thokr.git", branch: "main"
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/jrnxf/thokr/releases/download/v0.7.1/thokr-0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "4360a307521aca8b79ecd828bc11883fd4ab4b62bf44d3ff9d18786bbf57048c"
    end
    on_intel do
      url "https://github.com/jrnxf/thokr/releases/download/v0.7.1/thokr-0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "66e10937e512b38f603551930beed232e60ec3a3f637a5cd7223c28a08287eef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jrnxf/thokr/releases/download/v0.7.1/thokr-0.7.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "122a7e31eda5ca0c10659794358b88128da5eeb917830bf02038ba29e137a9b0"
    end
    on_intel do
      url "https://github.com/jrnxf/thokr/releases/download/v0.7.1/thokr-0.7.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6d772eabd4b254d4f2baa6902eef1b069aae13b1cbb3b8500e524f0094bbc4e5"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      # A release is one archive per system and architecture, holding a prebuilt binary.
      bin.install "thokr"
    end
  end

  test do
    assert_match(/thokr \d+\.\d+\.\d+/, shell_output("#{bin}/thokr --version"))
  end
end
