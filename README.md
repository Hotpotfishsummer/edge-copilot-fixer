# Edge Copilot Fixer

[中文版本](README.zh-CN.md)

## Overview

This PowerShell script fixes the Microsoft Edge Copilot sidebar functionality issue. It modifies the Edge browser configuration by changing the region settings from CN (China) to US, enabling Copilot sidebar access in regions where it's currently disabled.

## Features

- ✅ **Administrator Verification**: Ensures the script runs with required admin privileges
- ✅ **Edge Process Validation**: Confirms Edge browser is completely closed before modifications
- ✅ **Safe Configuration Update**: Modifies the Local State configuration file to enable Copilot
- ✅ **User-Friendly Prompts**: Clear step-by-step instructions in Chinese
- ✅ **Error Handling**: Comprehensive error checking and recovery guidance

## System Requirements

- **OS**: Windows 10 or later
- **Browser**: Microsoft Edge (any recent version)
- **Permissions**: Administrator rights required
- **Shell**: PowerShell (Windows 11 comes with PowerShell 7+)

## Installation

1. Clone or download this repository:
```bash
git clone https://github.com/yourusername/edge-copilot-fixer.git
cd edge-copilot-fixer
```

2. Or simply download the `fix-copilot.ps1` file directly.

## Usage

### Step 1: Prepare
1. **Close all Microsoft Edge windows** completely:
   - Click the menu button (three dots) in the top-right corner
   - Select "Close Microsoft Edge"
   - Ensure all Edge windows are closed

### Step 2: Run the Script
1. Open Windows Terminal or PowerShell as **Administrator**
2. Navigate to the script directory
3. Execute the script:
```powershell
.\fix-copilot.ps1
```

### Step 3: Follow the Prompts
- The script will verify Edge is closed
- Press any key to continue when prompted
- The configuration will be automatically updated
- You'll see a success message when complete

### Step 4: Verify
1. Reopen Microsoft Edge
2. The Copilot sidebar should now be available and functional
3. Click the Copilot icon in the sidebar to start using it

## What the Script Does

The script performs the following operations:

1. **Checks Admin Rights**: Verifies the script is running with administrator privileges
2. **Validates Edge Status**: Performs 3 checks (with 2-second intervals) to ensure Edge browser is completely closed
3. **Modifies Configuration**: Updates the Edge Local State configuration file:
   - Location: `%LOCALAPPDATA%\Microsoft\Edge\User Data\Local State`
   - Change: `"variations_country":"CN"` → `"variations_country":"US"`
4. **Provides Feedback**: Displays success/error messages throughout the process

## Configuration File Location

- **File Path**: `C:\Users\{YourUsername}\AppData\Local\Microsoft\Edge\User Data\Local State`
- **Modified Setting**: `variations_country` parameter
- **Change**: CN (disabled region) → US (enabled region)

## Troubleshooting

### Issue: "Need administrator privileges"
**Solution**: Right-click PowerShell and select "Run as Administrator"

### Issue: "Edge browser is still running"
**Solution**: 
- Use `Alt + F4` to close all Edge windows
- Check Task Manager (Ctrl + Shift + Esc) for any remaining Edge processes
- Force close any lingering processes if necessary

### Issue: "Cannot find Local State file"
**Solution**: 
- Ensure Microsoft Edge is installed
- Try reinstalling Edge if the file is missing
- Check that the path exists: `%LOCALAPPDATA%\Microsoft\Edge\User Data\`

### Issue: Copilot still not available after running the script
**Solution**:
- Restart your computer
- Clear Edge cache and cookies
- Reinstall Microsoft Edge if issues persist
- Check your internet connection

## Safety Notes

⚠️ **Important**:
- The script modifies Edge configuration files
- Back up your Edge profile if you're concerned
- Edge must be completely closed during modification
- Administrator rights are required
- Make sure you trust the script source before executing

## Compatibility

| Component | Version |
|-----------|---------|
| Windows | 10, 11 |
| PowerShell | 5.0+ (any version) |
| Edge | All recent versions |
| Copilot | Latest |

## Contributing

Contributions are welcome! Feel free to:
- Report bugs or issues
- Suggest improvements
- Submit pull requests
- Provide feedback

## License

This project is provided as-is for personal use. Please check local regulations regarding modification of browser settings.

## Disclaimer

This script modifies your Microsoft Edge configuration. Use at your own risk. The author is not responsible for any issues or data loss that may occur from using this script.

## Support

If you encounter issues:
1. Check the Troubleshooting section above
2. Review the script comments for additional context
3. Ensure all prerequisites are met
4. Try running on a different Windows account

---

**Last Updated**: January 2026
