# IP Connect ![](https://github.com/pawong/IPConnect/blob/d6d0bfed522e99b60daf7c99852108cdc280175f/IP%20Connect/Assets.xcassets/AppIcon.appiconset/icon_32x32@2x.png)

Shows the internet status, external and internal IP address in your Mac menu bar. Get up to date connection notifications when the status changes.

- Icons in color or black and white.
- Show external IP on menubar.
- Use system notifications of changes.

## Screenshots
![](Screenshot1.png)

## Installation

1. Download `IPConnect.zip` from [Versions](#versions) and double click it to unzip.
2. Drag `IP Connect.app` to your `Applications` folder.
3. Open the app.

### If macOS blocks the app

IP Connect is not notarized by Apple, so macOS blocks it the first time you open it. Only bypass this if you downloaded the app from this repository.

1. Open `IP Connect`. When the warning appears, click `Done` (not `Move to Trash`).
2. Open `System Settings > Privacy & Security`.
3. Scroll down to `Security` and click `Open Anyway` next to the message about IP Connect. The button is available for about an hour after step 1.
4. Click `Open Anyway` again and enter your password if asked.

You only need to do this once. IP Connect then appears in the menu bar.

Alternatively, remove the quarantine flag in a terminal and then open the app:
```bash
xattr -dr com.apple.quarantine "/Applications/IP Connect.app"
open "/Applications/IP Connect.app"
```

## Versions
>[2.0.0](builds/IPConnect_v2.0.0/IPConnect.zip)
>    Changes:
>    - Requires macOS 15 or later on Apple Silicon
>    - Updated networking and notifications to current macOS APIs
>    - Public IP lookup no longer blocks the app
>    - Opens the Network pane in System Settings
>    - Rejects invalid IP addresses
>    - About box and help fixes
>
>    This build is not notarized, see [Installation](#installation).

>[1.0.9](builds/IPConnect_v1.0.9/IPConnect.zip)
>    Changes:
>    - Ventura bug fixes

>[1.0.8](builds/IPConnect_v1.0.8/IPConnect.zip)
>    Changes:
>    - First Open Source Release


## Notes

You can enable `Location Services` via the commandline to map your current location. I've found that this can cause memory to leak, however, it never leaks a huge amount.

1. Quit IP Connect. And or kill the process by double clicking on it in the activity monitor and choosing Quit.
2. Open a terminal.
3. At the prompt, type the following command:
    ```bash
    open -a /Applications/IP\ Connect.app/ --args -L:1
    ```
    Use -L:1 for enabling, -L:0 for disabling.

## Support

**Bugs and requests?**  Please use the project's [issue tracker].

[![Issues](http://img.shields.io/github/issues/pawong/IPConnect.svg)](https://github.com/pawong/IPConnect/issues)

**Want to contribute?**  Please fork this repository and open a pull request with your new changes.

[![Pull requests](http://img.shields.io/github/issues-pr/pawong/IPConnect.svg?maxAge=3600)](https://github.com/pawong/IPConnect/pulls)

**Do you like it?**  Support the project by starring the repository or [tweet] about it.

## Thanks for looking! If you like what you see <a href="https://www.buymeacoffee.com/pwong"><img src="https://cdn.buymeacoffee.com/buttons/default-orange.png" alt="Buy Me A Coffee" height="37"></a>

**IP Connect** © 2022-2027, Mazookie, LLC. Released under the [MIT License](LICENSE).

[tweet]: https://twitter.com/intent/tweet?
[issue tracker]: https://github.com/pawong/IPConnect/issues/new

![](https://www.mazookie.com/img/Mazookie_full_logo_sticker_small.png)

Q: What is Mazookie?

A: Mazookie is a company that used to put apps on the MacOS App Store. This doesn't happen any more because Apple charges money to be a developer and there's no money in these apps, so the projects have been opensourced. Yeah, free stuff!
