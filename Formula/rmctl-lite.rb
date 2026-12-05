# This file is written by the rmctl release workflow; edits are overwritten.
class RmctlLite < Formula
  desc "Command-line client for the reMarkable cloud, without rendering"
  homepage "https://github.com/altessa-s/rmctl"
  version "1.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.4.2/rmctl-lite_1.4.2_darwin_arm64.zip"
      sha256 "4b8fe76c606abe0d336557ed0ff874e2b99b0e8f14e2bda213bfd0d271aec300"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.4.2/rmctl-lite_1.4.2_darwin_amd64.zip"
      sha256 "570299f459ae98ebb2cc603cb6af5c186ff487063611ce19248a4bb8a7b832b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.4.2/rmctl-lite_1.4.2_linux_arm64.tar.gz"
      sha256 "f1188b020c344291ec92f5315139797651674a2fca088bdd2388391ba5c049b3"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.4.2/rmctl-lite_1.4.2_linux_amd64.tar.gz"
      sha256 "b4341045f061749af22421c9df7f41d8e7481f59b58b57198f22aff9e34a1b1a"
    end
  end

  conflicts_with "rmctl", because: "both install an rmctl binary"

  def install
    bin.install "rmctl"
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
