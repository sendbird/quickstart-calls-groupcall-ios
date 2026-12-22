# iOS Quickstart for Group Call of Sendbird Calls
![Platform](https://img.shields.io/badge/platform-iOS-orange.svg)
![Languages](https://img.shields.io/badge/language-Swift-orange.svg)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://github.com/sendbird/quickstart-calls-ios/blob/develop/LICENSE.md)

## Introduction

This repository contains iOS sample apps that show how to build group voice and video calls in rooms with [Sendbird Calls SDK for iOS](https://github.com/sendbird/sendbird-calls-ios).

| Folder | Description |
|---|---|
| [`groupcall-swiftui/`](groupcall-swiftui) | **Main sample.** Sample app built with SwiftUI. Requires iOS 17.0 or later and Xcode 16 or later. |
| [`groupcall-uikit/`](groupcall-uikit) | Sample app built with UIKit and storyboards. Requires iOS 15.0 or later. |

Each folder is an independent Xcode project. Open the project in the folder you want to try and follow the README in that folder. If you are starting a new app, start with [`groupcall-swiftui/`](groupcall-swiftui).

Both apps use the same bundle identifier, `com.sendbird.calls.quickstart.rooms`. Install only one of them on a device at a time, and delete the installed one before you install the other. If you install the UIKit sample over the SwiftUI sample, iOS keeps the window scene of the SwiftUI sample, and the UIKit sample shows a black screen.

### More about Sendbird Calls for iOS

Find out more about Sendbird Calls for iOS on [Calls for iOS doc](https://sendbird.com/docs/calls/v1/ios/getting-started/about-calls-sdk). If you need any help in resolving any issues or have questions, visit [our community](https://community.sendbird.com).

## Configure guest login

Create or select a Calls-enabled test application in the [Sendbird Dashboard](https://dashboard.sendbird.com). Both samples accept an access token on the sign-in screen. If you provide one, skip this section.

**Guest login is off by default for new Sendbird applications.** Enable it only for a test application when signing in without a token. Never enable it in production for this sample.

| Setting | Default | For sign-in without a token |
| --- | --- | --- |
| Access token permission | Deny login | Read & Write |

Use a test user ID that has never been issued an access or session token. Users who have been issued a token still need one to sign in.

### Option 1. Use the Sendbird CLI

Use a verified Sendbird account and [Sendbird CLI](https://tools.docs.sendbird.com/readme/quickstart) 0.7.0 or later. CLI 0.7.0 requires Node.js 22.23.4+ (22.x) or 24.22.1+ (24.x).

```sh
npm install -g @sendbird/cli@latest
sendbird login
sendbird org list
sendbird app list
```

Replace `YOUR_ORG_ID` and `YOUR_APP_ID` below with your organization ID and the same test App ID you used in the sample. Check both IDs before running any command. If an AI assistant is helping, it should explain which settings it needs to change and ask for your approval first.

To preview the change, replace `--yes` with `--dry-run`.

```sh
sendbird app auth-policy set --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --guest-user-policy 0 --yes
```

### Option 2. Use the Sendbird Dashboard

Select your test application in the [Sendbird Dashboard](https://dashboard.sendbird.com) and go to **Settings > Application > Security**. Under **Access token permission**, select **Read & Write** and click **Save**.

### After testing

Restore the previous access token permission. To return to the default, select **Deny login** and click **Save**, or run this command for the same test application.

```sh
sendbird app auth-policy set --org-id YOUR_ORG_ID --app-id YOUR_APP_ID --guest-user-policy 2 --yes
```
