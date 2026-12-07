# Generated with JReleaser 1.27.0 at 2026-12-07T22:10:50.067363818Z

class Gherkin < Formula
  desc "Commandline interface to work Gherkin documents"
  homepage "https://cucumber.io"
  version "0.1.2"
  license "MIT AND Apache-2.0 AND (GPL-2.0 WITH Classpath-exception-2.0)"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.2/gherkin-standalone-0.1.2-linux-aarch_64.zip"
    sha256 "aa3394e24d7f8389ff9634715634be6b7ed829297f73ac76e16f1bd63d6ee780"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.2/gherkin-standalone-0.1.2-linux-x86_64.zip"
    sha256 "f43497399d40220d95ee348921be02c7ac63dec4440d04aa0ca650e577034035"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.2/gherkin-standalone-0.1.2-osx-aarch_64.zip"
    sha256 "ab7d34d32ac03ab4cec2ed955bb2d1817e1cde456ecf58bbab7945b8f6afc45a"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.1.2/gherkin-standalone-0.1.2-osx-x86_64.zip"
    sha256 "f7ae8a3a8b07518e2e7960fc1c75723a75ad1591c607c6ad0947177504992132"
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
