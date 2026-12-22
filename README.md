# IDFVRandom

This tweak replaces `-[UIDevice identifierForVendor]` and `-[ASIdentifierManager advertisingIdentifier]` with random UUIDs generated when the target process starts.

Change the Bundle ID in both `Makefile` and `IDFVRandom.plist`, then build with GitHub Actions.
