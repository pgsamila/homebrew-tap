cask "smartdiskcleaner" do
    version "1.0.0"
    sha256 "79157371faf533153a485073db163ff9c072e526bb962a16fb0f37aac27abfda"
    
    url "https://github.com/pgsamila/SmartDiskCleaner/releases/download/v#{version}/SmartDiskCleaner-#{version}.dmg" 
    name "SmartDiskCleaner" 
    desc "Safe and transparent developer disk cleaner for macOS" 
    homepage "https://github.com/pgsamila/SmartDiskCleaner" 
    
    depends_on macos: ">= :sonoma" 
    app "SmartDiskCleaner.app" 
    
    postflight do system_command "/usr/bin/xattr", 
        args: ["-cr", "#{appdir}/SmartDiskCleaner.app"] 
    end 
    
    zap trash: [ 
        "~/Library/Preferences/com.pocketkit.SmartDiskCleaner.plist", 
    ]
end