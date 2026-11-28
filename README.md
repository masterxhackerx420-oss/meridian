<p align="center">
  <img src="cover.jpg" alt="Meridian, a world atlas" width="100%">
</p>

# Meridian

Meridian is an installable world atlas. Color countries by a measure, open one for its record, and pull the last 24 hours of headlines.

Click a country on the map, or search for its name. The side panel opens that country and loads headlines from the last 24 hours at the top. The United States is one shape, so click it for national headlines. State borders are not drawn.

## Download an installer

The app's Install button builds a file for the site you are on. Use that when the app is published. These copies in the repo ask you to paste that published link, then they install Meridian.

| System | File | What to do |
| --- | --- | --- |
| Linux | [install/linux/install.sh](install/linux/install.sh) | `sh install.sh` then paste the link. Meridian appears in the application menu. The website also offers `meridian.deb`. |
| Mac | [install/macos/Meridian.command](install/macos/Meridian.command) | Double-click. It asks for the link and puts Meridian.app in Applications. The website also offers `Meridian-mac.zip`. |
| Windows | [install/windows/Install-Meridian.ps1](install/windows/Install-Meridian.ps1) | Right-click, Run with PowerShell, or run `Install-Meridian.cmd`. Shortcuts land on the Desktop and in Start. The website also offers `Meridian-windows.zip`. |
| Android | [install/android/Open-Meridian.html](install/android/Open-Meridian.html) | Open the file in Chrome, paste the link, then use the Chrome menu and choose Install app. This is not a Play Store APK. |

There is no store account. Linux, Mac, and Windows get a launcher that opens the published atlas. Android installs from Chrome.
