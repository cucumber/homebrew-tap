# Generated with JReleaser 1.27.0 at 2026-12-07T22:17:57.366975135Z

class CucumberMessages < Formula
  desc "A commandline interface to work with Cucumber Messages"
  homepage "https://cucumber.io"
  version "0.4.0"
  license "MIT AND Apache-2.0 AND (GPL-2.0 WITH Classpath-exception-2.0)"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.4.0/cucumber-messages-standalone-0.4.0-linux-aarch_64.zip"
    sha256 "48187288a1aa29da78f713fe563ce8c7533a57c4f37b0b715d7d629cd30a26dc"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.4.0/cucumber-messages-standalone-0.4.0-linux-x86_64.zip"
    sha256 "09b420b4cb84280d39a606fec66b0a0aeb40afe4e6b226b09d58719e616249bf"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.4.0/cucumber-messages-standalone-0.4.0-osx-aarch_64.zip"
    sha256 "ca8cdbb95224f0b7a16579c96cd282df92442d7cb3d048be902d25ed5dab5177"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.4.0/cucumber-messages-standalone-0.4.0-osx-x86_64.zip"
    sha256 "a82c5f56ec55ecf28216412816493af2b3f5a2ac4cabcb3dcabf61b5b5b638f7"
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
    assert_match "0.4.0", output
  end
end
