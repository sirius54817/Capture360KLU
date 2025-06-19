# Keystore for App Signing

This directory contains the keystore file used to sign the release APK.

## Generate Keystore

If you need to generate a new keystore, run the following command:

```bash
keytool -genkey -v -keystore release-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias release
```

This will prompt you for:
- Keystore password
- Key password
- Distinguished name fields (CN, OU, O, L, ST, C)

## Important Security Notes

- Keep your keystore file and passwords secure
- Do not commit the actual keystore file to version control
- Consider using environment variables or a secure vault for passwords in CI/CD environments
