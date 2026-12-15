cask "dive-bar" do
  version "1.0.0"
  sha256 "c86adabf7ed3b0cc5662480eb425fae0747158e8d1b999eaeca83f286206e366"

  url "https://github.com/ddrager/dive-bar/releases/download/#{version}/Dive-Bar-Mac-#{version}-source.tar.gz"
  name "Dive Bar"
  desc "USB companion for controlling Skydive Voice from BUSY Bar"
  homepage "https://github.com/ddrager/dive-bar"

  depends_on macos: :sonoma

  app "Dive Bar.app"

  preflight_steps do
    run "/bin/bash",
        args: ["{{staged_path}}/mac/build.sh", "{{staged_path}}"],
        env:  {
          "SIGN_IDENTITY"           => "-",
          "CLANG_MODULE_CACHE_PATH" => "{{temp}}/modules",
          "SWIFT_MODULECACHE_PATH"  => "{{temp}}/modules",
        }
  end

  caveats <<~EOS
    Dive Bar was built locally from Swift source with an ad hoc signature.
    Quit older copies before opening Dive Bar. Allow Accessibility for
    Dive Bar in System Settings, then connect the BUSY Bar over USB.
    Get the matching device app and instructions at:
      https://github.com/ddrager/dive-bar#connect-your-mac
  EOS
end
