# Motorola Dolby Atmos integration (lyriq)

This device-tree integration packages Motorola's stock Dolby DAX UI/service and framework dependencies, registers the stock DAP and volume/listener effects, starts the stock DMS AIDL HAL, and supplies its VINTF and SELinux policy.

## Required companion repository

The matching `dolby` branch in `TheMuppets/proprietary_vendor_motorola_lyriq` supplies the DMS service, DAP/DMS shared libraries, AIDL effect libraries, and `dax-default.xml` tuning data. Both repositories must be synced to their `dolby` branches.

## Included stock framework components

The APKs and framework JARs in `prebuilt/` were extracted from the Motorola Edge 40 RETBR stock firmware baseline `V1TLS35.73-60-3-14`. `daxService.apk` and `MotorolaSettingsProvider.apk` are installed as platform-signed privileged system_ext apps; `MotoDolbyDax3.apk` and `MotoSstSoundService.apk` retain their stock signatures.

## Integration notes

- `libdlbpreg` is explicitly installed because the stock DAP and volume effect libraries depend on it.
- The stock spatializer library is retained in the vendor repository but its effect is deliberately not registered in `audio_effects_config.xml`: enabling it caused the audio HAL to crash on lyriq.
- DAP (`libswdapaidl`), Game DAP, and DLB volume/listener effects are registered with the AIDL effect type UUID required by this platform's effect factory.
- The DMS AIDL service is declared in the device VINTF manifest and framework compatibility matrix, with dedicated service labels and persistent-data policy.
- No kernel changes are required for this integration.

## Product integration

`lineage_lyriq.mk` inherits `device/motorola/lyriq/dolby.mk`, which installs the modules and copies the stock XML, init, VINTF, permission, feature, and framework files.
