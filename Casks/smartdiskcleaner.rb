cask "smartdiskcleaner" do
    version "1.1.0"
    sha256 "6858f3a6422015d0bb1715ed33bb73426079fbb791efc919f2badf411a138df5"
    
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
