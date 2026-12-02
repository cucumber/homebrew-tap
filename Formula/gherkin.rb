# Generated with JReleaser 1.27.0 at 2026-12-02T01:50:42.247977042Z

class Gherkin < Formula
  desc "Commandline interface to work Gherkin documents"
  homepage "https://cucumber.io"
  version "0.1.1"
  license "MIT AND Apache-2.0 AND (GPL-2.0 WITH Classpath-exception-2.0)"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.1/gherkin-standalone-0.1.1-linux-aarch_64.zip"
    sha256 "a1a41e7dfafa809022072dbf9bf32b1c188bde9d851beb3b17eca980ee657d8c"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.1/gherkin-standalone-0.1.1-linux-x86_64.zip"
    sha256 "6ae4fddbf2e1aae522954800dac93fb4d2bf2ea9383458b9bed6afbe48e72bb0"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.1/gherkin-standalone-0.1.1-osx-aarch_64.zip"
    sha256 "2c7bfdb57775aa977aadb3d982dc54cfc4a4dd1d3e171f8302c2c58770511fec"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.1/gherkin-standalone-0.1.1-osx-x86_64.zip"
    sha256 "0f8cc4a386155c4e620b855a8d5a3ddaf7aac8f670f5f2d8d4c5b03315dd242e"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/gherkin" => "gherkin"
  end

  def post_install
    if OS.mac?
      Dir["#{libexec}/lib/**/*.dylib"].each do |dylib|
        chmod 0664, dylib
        MachO::Tools.change_dylib_id(dylib, "@rpath/#{File.basename(dylib)}")
        MachO.codesign!(dylib)
        chmod 0444, dylib
      end
    end
  end

  test do
    output = shell_output("#{bin}/gherkin --version")
    assert_match "0.1.1", output
  end
end
