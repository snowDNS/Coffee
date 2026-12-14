# BADSNOW_QUERY

Private iOS security research workspace for controlled, reproducible validation and responsible disclosure.

## Project
- App target: `BADSNOW_QUERY`
- Repository: `snowDNS/Coffee`
- Initial device under evaluation: iPhone 12 / iOS 27.0
- Research references: Erosion and evenworse_query

## Safety and scope
This repository contains a benign research dashboard and tests confined to the app's own sandbox. It does not contain code or instructions to escape the iOS sandbox, access other apps' private containers, or escalate privileges.

Any security finding must be recorded with:
1. exact device and OS build,
2. app version and signing/entitlement details,
3. reproducible steps in an authorized test environment,
4. unmodified logs and evidence,
5. clear distinction between observed facts and hypotheses.

## Build
GitHub Actions uses XcodeGen and Xcode on macOS to compile the iOS app. The initial workflow creates an **unsigned** IPA artifact for build inspection. An unsigned IPA is not installable as-is; device installation requires valid signing and provisioning.

## UI reference
The Calif screenshot supplied by the project owner still needs to be added to the repository or uploaded in the chat before pixel-level matching can be done.
