# Generated with JReleaser 1.27.0 at 2026-12-07T23:14:17.435167827Z

class CucumberMessages < Formula
  desc "A commandline interface to work with Cucumber Messages"
  homepage "https://cucumber.io"
  version "0.4.0"
  license "MIT AND Apache-2.0 AND (GPL-2.0 WITH Classpath-exception-2.0)"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.4.0/cucumber-messages-standalone-0.4.0-linux-aarch_64.zip"
    sha256 "5b1dd3e08cbf1378b96d0453d4a5c46f1309066b2c30d6a665e160f1ac33da64"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.4.0/cucumber-messages-standalone-0.4.0-linux-x86_64.zip"
    sha256 "146bbff4a57a30693ef4aedfe806e53ac819ee27afbd5cf8727eff59482534a1"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.4.0/cucumber-messages-standalone-0.4.0-osx-aarch_64.zip"
    sha256 "033746834ef290ef02c41aefea67e3f480a56271038ebac93600ddd9f1a4c2ee"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/cucumber/messages-cli/releases/download/v0.4.0/cucumber-messages-standalone-0.4.0-osx-x86_64.zip"
    sha256 "1fae20156aa647858e78c772b2eb5a6a4705c3329b9de132e5fc956fa1fbf234"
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
