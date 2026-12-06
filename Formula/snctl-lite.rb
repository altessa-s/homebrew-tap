# This file is written by the snctl release workflow; edits are overwritten.
class SnctlLite < Formula
  desc "Command-line client for the Supernote cloud, without rendering"
  homepage "https://github.com/altessa-s/snctl"
  version "1.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.2/snctl-lite_1.0.2_darwin_arm64.zip"
      sha256 "2a193326a68adfb417c74d710d254b17c0f94b6d6ef9657f448d231578986107"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.2/snctl-lite_1.0.2_darwin_amd64.zip"
      sha256 "a2a70d46a5e8b4111e1c01098b31e955c10ccd9f4ac74d3d8bd04e57a625ae98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.2/snctl-lite_1.0.2_linux_arm64.tar.gz"
      sha256 "874515acc24043e9f7be28e90bd7b976d9060369c3d6b665fa7c9e4ca7d6d33e"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.2/snctl-lite_1.0.2_linux_amd64.tar.gz"
      sha256 "7d5075e976386cf5d8b0edc522a2d5b1d769e236cae57f146502b4e0cd32ae75"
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
