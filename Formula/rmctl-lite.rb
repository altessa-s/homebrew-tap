# This file is written by the rmctl release workflow; edits are overwritten.
class RmctlLite < Formula
  desc "Command-line client for the reMarkable cloud, without rendering"
  homepage "https://github.com/altessa-s/rmctl"
  version "1.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.2/rmctl-lite_1.5.2_darwin_arm64.zip"
      sha256 "86a90af3e972511b86f2f38fc8ccbbdfeda45c49b82a79cd82504c9c867a2bb8"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.2/rmctl-lite_1.5.2_darwin_amd64.zip"
      sha256 "b3a5c8f35f39a1cbc01ce10514c6d4a3ecdd1c51cb863dded1401e3af74903f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.2/rmctl-lite_1.5.2_linux_arm64.tar.gz"
      sha256 "79906024d595965a6c97d19cc903b8bede03968ecf2e14592f7272621d66adb9"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.2/rmctl-lite_1.5.2_linux_amd64.tar.gz"
      sha256 "d445981d280d927aba47578321d5bc478f2e817018cd9e280871dd92335b05dd"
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
