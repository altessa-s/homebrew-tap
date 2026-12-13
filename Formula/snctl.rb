# This file is written by the snctl release workflow; edits are overwritten.
class Snctl < Formula
  desc "Command-line client for the Supernote cloud"
  homepage "https://github.com/altessa-s/snctl"
  version "1.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.3/snctl_1.0.3_darwin_arm64.zip"
      sha256 "90556a3a6f0d3b5c97adc1d50cb73bc0306cd981abd5bd78c159352eb856c046"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.3/snctl_1.0.3_darwin_amd64.zip"
      sha256 "27a8cbe3d37d7af6aacffe7e468fbea29c4aa175eae2a3f267fc35d6437e93a0"
    end
  end

  on_linux do
    depends_on "cairo"
    depends_on "gdk-pixbuf"
    depends_on "freetype"

    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.3/snctl_1.0.3_linux_arm64.tar.gz"
      sha256 "56fe53f299e3a7be7f1420f456a9153db8e740f81f65d207c5528b16cfbddc76"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.3/snctl_1.0.3_linux_amd64.tar.gz"
      sha256 "b829e09f5ce29b135fd55ff1b93224e04646f1256383c0745988f41a8fd91d32"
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
