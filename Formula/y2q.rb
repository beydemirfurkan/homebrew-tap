class Y2q < Formula
  desc "Post-quantum readiness scanner for TLS and SSH endpoints, server configuration, keys and source code"
  homepage "https://github.com/beydemirfurkan/y2q"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/beydemirfurkan/y2q/releases/download/v0.1.1/y2q-aarch64-apple-darwin.tar.xz"
      sha256 "b14b8104224f2c047425bad2e8078694e904edcb8b0cfd8227b18eb52d09187d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/beydemirfurkan/y2q/releases/download/v0.1.1/y2q-x86_64-apple-darwin.tar.xz"
      sha256 "61563d03ad1a100a6cd8c2ba27eaaa707ace81be7db9cf9d50c9cbde1edd93b8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/beydemirfurkan/y2q/releases/download/v0.1.1/y2q-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "24cd3f378c0d6bdf3ffe93bb68160419bf3911542d443985c93e8f25c9aca296"
    end
    if Hardware::CPU.intel?
      url "https://github.com/beydemirfurkan/y2q/releases/download/v0.1.1/y2q-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "01f37b7bee88295a0af9d076711159ad8ea992606fa5640e761b5387ba79c13c"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "y2q"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "y2q"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "y2q"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "y2q"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
