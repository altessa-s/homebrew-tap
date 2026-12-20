# This file is written by the snctl release workflow; edits are overwritten.
class Snctl < Formula
  desc "Command-line client for the Supernote cloud"
  homepage "https://github.com/altessa-s/snctl"
  version "1.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.4/snctl_1.0.4_darwin_arm64.zip"
      sha256 "73394686d81496f596dcea378000fa27e9504441c4165920118882a9e411712c"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.4/snctl_1.0.4_darwin_amd64.zip"
      sha256 "de1e3d7af777566ce8785587c031fcdafbad3b08728497fdeffd08f7275900f9"
    end
  end

  on_linux do
    depends_on "cairo"
    depends_on "gdk-pixbuf"
    depends_on "freetype"

    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.4/snctl_1.0.4_linux_arm64.tar.gz"
      sha256 "ac4ec092dc10e7f2ef81efb4b399a45ab2cff830a6a6aef9469473e0a4273f64"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.4/snctl_1.0.4_linux_amd64.tar.gz"
      sha256 "8174c30ebe09622dcc49698ca3993bde306fd2763a8a91f6ca8e8a4f283f132f"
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
