# This file is written by the rmctl release workflow; edits are overwritten.
class Rmctl < Formula
  desc "Command-line client for the reMarkable cloud"
  homepage "https://github.com/altessa-s/rmctl"
  version "1.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.4.2/rmctl_1.4.2_darwin_arm64.zip"
      sha256 "710150335fcc0921bf5433a7a68ab29374b4433e3b17003a95c74734aad76787"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.4.2/rmctl_1.4.2_darwin_amd64.zip"
      sha256 "f9757b5f6b2ffb75098742d588b4121096ed4e328ec229de2a56fedb38992f0a"
    end
  end

  on_linux do
    depends_on "cairo"
    depends_on "fontconfig"
    depends_on "gdk-pixbuf"
    depends_on "harfbuzz"
    depends_on "pango"

    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.4.2/rmctl_1.4.2_linux_arm64.tar.gz"
      sha256 "c5ccc712c5d7a3623225e9dbd67d76626d4b08b66327f27d7fc430b7fb2d790e"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.4.2/rmctl_1.4.2_linux_amd64.tar.gz"
      sha256 "0458ed6995ab8a1671503985ba11d2fee660c2d4792c5e2d038a6db413fd8d63"
    end
  end

  conflicts_with "rmctl-lite", because: "both install an rmctl binary"

  def install
    if OS.linux?
      libexec.install "rmctl", "libpdfium.so"
      bin.install_symlink libexec/"rmctl"
    else
      bin.install "rmctl"
    end
    generate_completions_from_executable(bin/"rmctl", "completion")
    doc.install "licenses" if File.directory?("licenses")
  end

  service do
    run [opt_bin/"rmctl", "mirror", "run", "--service"]
    keep_alive successful_exit: false
    log_path var/"log/rmctl-mirror.log"
    error_log_path var/"log/rmctl-mirror.log"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/rmctl version").strip
  end
end
