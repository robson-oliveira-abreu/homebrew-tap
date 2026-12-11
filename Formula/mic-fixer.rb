class MicFixer < Formula
  desc "Keep your Mac's microphone as input when Bluetooth headphones connect"
  homepage "https://github.com/robson-oliveira-abreu/mic-fixer"
  url "https://github.com/robson-oliveira-abreu/mic-fixer/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "65e74a6bf7e8db5bcbf317eb62856fb28f956c28b9ba65c7341bfc6f6166fec7"
  license "MIT"

  depends_on :macos
  uses_from_macos "swift" => :build

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release"
    bin.install ".build/release/mic-fixer"
  end

  def caveats
    <<~EOS
      To start mic-fixer now and at every login, run:
        mic-fixer start

      Before uninstalling, run:
        mic-fixer uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mic-fixer --version")
  end
end
