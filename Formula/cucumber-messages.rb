# Generated with JReleaser 1.26.0 at 2026-09-22T22:47:10.846521988Z

class CucumberMessages < Formula
  desc "A commandline interface to work with Cucumber Messages"
  homepage "https://cucumber.io"
  version "0.3.5"
  license "MIT AND Apache-2.0 AND (GPL-2.0 WITH Classpath-exception-2.0)"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.3.5/cucumber-messages-standalone-0.3.5-linux-aarch_64.zip"
    sha256 "1cedbcb1a10e13181e74fe2216cb33862facf6847b2ac96a8854cfea9d138fb5"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.3.5/cucumber-messages-standalone-0.3.5-linux-x86_64.zip"
    sha256 "c76c85abdcf5b77098d10b8edc838b0514df9a94e2cdb1b39134704723fb5875"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.3.5/cucumber-messages-standalone-0.3.5-osx-aarch_64.zip"
    sha256 "4054daa63719a84ab90c96b43689e0f24638f4f62b412a42f17249feee75f4f2"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.3.5/cucumber-messages-standalone-0.3.5-osx-x86_64.zip"
    sha256 "9e57701faa76dd3dc7f124d743f04f51a53b64f99c5ae24b9b72d1b4d47ef89c"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/cucumber-messages" => "cucumber-messages"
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
    output = shell_output("#{bin}/cucumber-messages --version")
    assert_match "0.3.5", output
  end
end
