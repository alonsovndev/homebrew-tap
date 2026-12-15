require "shellwords"

class CodeAgentHarness < Formula
  desc "Standardized engineering workflows for AI coding tools"
  homepage "https://github.com/alonsovndev/code-agent-harness"
  url "https://github.com/alonsovndev/code-agent-harness/releases/download/v0.3.0/code-agent-harness-v0.3.0.tar.gz"
  version "0.3.0"
  sha256 "907b58420f6bd3c976dc0465192e9c991bdc5b6feece9b084a33b6d210a87f37"
  license "MIT"

  def install
    libexec.install Dir["*"]
    (libexec/".cah-package-version").write "v#{version}\n"
    (bin/"cah").write <<~SH
      #!/bin/bash
      export CAH_HOMEBREW_ROOT=#{Shellwords.escape(opt_libexec.to_s)}
      export CAH_HOMEBREW_BIN=#{Shellwords.escape((HOMEBREW_PREFIX/"bin/cah").to_s)}
      exec "$CAH_HOMEBREW_ROOT/scripts/cah.sh" "$@"
    SH
    chmod 0755, bin/"cah"
  end

  def caveats
    <<~EOS
      Run cah setup to configure your coding tools.
      After brew upgrade, run cah setup --managed to refresh configuration links.
      Before brew uninstall, run cah uninstall --all to restore user backups.
    EOS
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/cah version").strip
    assert_match "Usage:", shell_output("#{bin}/cah --help")
  end
end
