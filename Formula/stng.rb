class Stng < Formula
  desc "Language-aware string extraction for Go and Rust binaries"
  homepage "https://github.com/atomdrift-project/stng"

  license "Apache-2.0"

  head do
    url "https://github.com/atomdrift-project/stng.git", branch: "main"

    depends_on "rust" => :build
  end

  # Optional disassembler integration enables deeper extraction and --xorscan.
  depends_on "rizin" => :recommended

  on_macos do
    on_arm do
      url "https://github.com/atomdrift-project/stng/releases/download/v3.2.0/stng-3.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "bf7f78531b35c63f551cedb99300c787736981da8f57c87966c66b3ff9e7c003"
    end
    on_intel do
      url "https://github.com/atomdrift-project/stng/releases/download/v3.2.0/stng-3.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "d32abf6592b8568061ee9903ff20de11dd4697b248100bd773aa34a4070edb20"
    end
  end

  # Static musl binaries avoid host glibc and libstdc++ requirements.
  on_linux do
    on_arm do
      url "https://github.com/atomdrift-project/stng/releases/download/v3.2.0/stng-3.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "28cee2fbb59df65ee79e23533de1971492695c863e255430d742e6cf8a0ca067"
    end
    on_intel do
      url "https://github.com/atomdrift-project/stng/releases/download/v3.2.0/stng-3.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "14c7abb5c5e96513381637ca41dd82e3f5901947fd979e3dd55a3639e45b170c"
    end
  end

  def install
    if build.head?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "stng"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stng --version")
  end
end
