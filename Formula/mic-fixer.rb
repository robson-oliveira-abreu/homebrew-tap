class MicFixer < Formula
  desc "Keep your Mac's microphone as input when Bluetooth headphones connect"
  homepage "https://github.com/robson-oliveira-abreu/mic-fixer"
  url "https://github.com/robson-oliveira-abreu/mic-fixer/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "67b47d8c6fdf5bcbcc7ae0363df62bd5e76c2176e96c2bbf6041939aa4882c03"
  license "MIT"

  depends_on :macos
  uses_from_macos "swift" => :build

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release"
    bin.install ".build/release/mic-fixer"
  end

  service do
    run [opt_bin/"mic-fixer"]
    keep_alive successful_exit: false
    process_type :interactive
    log_path var/"log/mic-fixer.log"
    error_log_path var/"log/mic-fixer.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mic-fixer --version")
  end
end
