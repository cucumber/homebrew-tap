# Generated with JReleaser 1.27.0 at 2026-12-07T23:05:57.306053934Z

class Gherkin < Formula
  desc "Commandline interface to work Gherkin documents"
  homepage "https://cucumber.io"
  version "0.1.2"
  license "MIT AND Apache-2.0 AND (GPL-2.0 WITH Classpath-exception-2.0)"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.2/gherkin-standalone-0.1.2-linux-aarch_64.zip"
    sha256 "1437179ec3e87537ecda81a85375bb1bad85aaac4da18dcf6f95a952ff4497f5"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.2/gherkin-standalone-0.1.2-linux-x86_64.zip"
    sha256 "451fdc74e0974d08dadc8c954f8fd0b9450f8de60e7986c661267563f22a1621"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.2/gherkin-standalone-0.1.2-osx-aarch_64.zip"
    sha256 "1fb72f0131424a07c396594b6c157fdd710c2a1a6b7ced6778463f38ab3325d2"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.2/gherkin-standalone-0.1.2-osx-x86_64.zip"
    sha256 "e78f8422e248a7eb947005791cab08cbc73d02800991cfb5d9471af822cc9781"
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
    assert_match "0.1.2", output
  end
end
