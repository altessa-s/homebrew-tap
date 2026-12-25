# This file is written by the snctl release workflow; edits are overwritten.
class SnctlLite < Formula
  desc "Command-line client for the Supernote cloud, without rendering"
  homepage "https://github.com/altessa-s/snctl"
  version "1.0.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.5/snctl-lite_1.0.5_darwin_arm64.zip"
      sha256 "c492797aecd88766ed9cbc739d8748aa7e87a6509800021560b28a7e0005cc40"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.5/snctl-lite_1.0.5_darwin_amd64.zip"
      sha256 "dcd39f7337004948972afa7ec24b2760b0ee287ca4fa257179a4c578763dbca0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.5/snctl-lite_1.0.5_linux_arm64.tar.gz"
      sha256 "e48e8b331d1effd472fff9dd66c92693b6334920daafa9634e28fd58122e2b48"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.5/snctl-lite_1.0.5_linux_amd64.tar.gz"
      sha256 "4675733cc3dc5e769b63a002c9718dc9ec08a4f07c9ad196f176feb712ef14f4"
    end
  end

  conflicts_with "snctl", because: "both install an snctl binary"

  def install
    bin.install "snctl"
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
