# Generated with JReleaser 1.27.0 at 2026-12-07T23:25:48.954366801Z

class Gherkin < Formula
  desc "Commandline interface to work Gherkin documents"
  homepage "https://cucumber.io"
  version "0.2.0"
  license "MIT AND Apache-2.0 AND (GPL-2.0 WITH Classpath-exception-2.0)"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.2.0/gherkin-standalone-0.2.0-linux-aarch_64.zip"
    sha256 "5fc1fa06002aedf3ecf8e37e7e1d25f0e6ae1f661f70726cdceb64509b89f735"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.2.0/gherkin-standalone-0.2.0-linux-x86_64.zip"
    sha256 "e979e7ca3a13da9af1fc8014ec0e9819c6cfcefce402bdbaa2bed37674105766"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.2.0/gherkin-standalone-0.2.0-osx-aarch_64.zip"
    sha256 "9d6459edb56a60307cdbea0d7becacd590a70cdeff1ecd3e6da8c8655e86760b"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/cucumber/gherkin-cli/releases/download/v0.2.0/gherkin-standalone-0.2.0-osx-x86_64.zip"
    sha256 "4e20b54951575c184ce975cfae12beb9d8f1ad61fdfa6f768c389bc33bdda700"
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
    assert_match "0.2.0", output
  end
end
