# This file is written by the snctl release workflow; edits are overwritten.
class Snctl < Formula
  desc "Command-line client for the Supernote cloud"
  homepage "https://github.com/altessa-s/snctl"
  version "1.0.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.5/snctl_1.0.5_darwin_arm64.zip"
      sha256 "64eb8fa78fbbb8abf705947d5d910d4e5da34d1852899a212b2a990d3ac297ad"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.5/snctl_1.0.5_darwin_amd64.zip"
      sha256 "b1d32c57571e0808bc78bda09125f5765872d0fc6e4d90b7d90a47179f9d64fe"
    end
  end

  on_linux do
    depends_on "cairo"
    depends_on "gdk-pixbuf"
    depends_on "freetype"

    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.5/snctl_1.0.5_linux_arm64.tar.gz"
      sha256 "6cf6f1d5de922ce1622aecd523d1c19a24d2ccc07153b7cb35c490040dc0a715"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.5/snctl_1.0.5_linux_amd64.tar.gz"
      sha256 "b10244706068e85514d57a8429d7be81f2165fb1d1e4eae01596d94f78e542d9"
    end
  end

  conflicts_with "snctl-lite", because: "both install an snctl binary"

  def install
    if OS.linux?
      libexec.install "snctl", "libpdfium.so"
      bin.install_symlink libexec/"snctl"
    else
      bin.install "snctl"
    end
    generate_completions_from_executable(bin/"snctl", "completion")
    doc.install "licenses" if File.directory?("licenses")
  end

  service do
    run [opt_bin/"snctl", "mirror", "run", "--service"]
    keep_alive successful_exit: false
    log_path var/"log/snctl-mirror.log"
    error_log_path var/"log/snctl-mirror.log"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/snctl version").strip
  end
end
