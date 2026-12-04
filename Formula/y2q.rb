class Y2q < Formula
  desc "Post-quantum readiness scanner for TLS and SSH endpoints, server configuration, keys and source code"
  homepage "https://github.com/beydemirfurkan/y2q"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/beydemirfurkan/y2q/releases/download/v0.1.0/y2q-aarch64-apple-darwin.tar.xz"
      sha256 "ba95ffc5086a3b06ff6908d86ffdb9171b03f0ce83dfc1b1a713221bcaf4fb63"
    end
    if Hardware::CPU.intel?
      url "https://github.com/beydemirfurkan/y2q/releases/download/v0.1.0/y2q-x86_64-apple-darwin.tar.xz"
      sha256 "eb31c653432417a6d989ba9b972f99a03ee99df27acb9671cd20b69edf428a06"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/beydemirfurkan/y2q/releases/download/v0.1.0/y2q-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "09bc69248f98793658c65d34d635ecdb0c876305832513f212c2178810405c15"
    end
    if Hardware::CPU.intel?
      url "https://github.com/beydemirfurkan/y2q/releases/download/v0.1.0/y2q-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0076143c2c7a43e2097ce961d86f88a47206720962ee29015993ce041911252b"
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
