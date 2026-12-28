# Stock Motorola Dolby Atmos integration for lyriq

PRODUCT_PACKAGES += \
    MotoDolbyDax3 \
    daxService \
    MotorolaSettingsProvider \
    MotoSstSoundService \
    vendor.dolby.dms.service \
    libdapparamstorage \
    libdlbdsservice \
    libdlbpreg \
    libdmshal \
    libspatializerparamstorage \
    vendor.dolby.dms-V1-ndk \
    vendor.dolby.hardware.dms@2.0 \
    libdlbvolaidl \
    libswdapaidl \
    libswgamedapaidl

PRODUCT_COPY_FILES += \
    device/motorola/lyriq/dolby/prebuilt/com.motorola.frameworks.core.addon.jar:$(TARGET_COPY_OUT_SYSTEM)/framework/com.motorola.frameworks.core.addon.jar \
    device/motorola/lyriq/dolby/prebuilt/com.motorola.frameworks.core.addon.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/com.motorola.frameworks.core.addon.xml \
    device/motorola/lyriq/dolby/prebuilt/moto-settings.jar:$(TARGET_COPY_OUT_SYSTEM)/framework/moto-settings.jar \
    device/motorola/lyriq/dolby/prebuilt/moto-settings.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/moto-settings.xml \
    device/motorola/lyriq/dolby/prebuilt/motoaudioeffectsdk.jar:$(TARGET_COPY_OUT_SYSTEM)/framework/motoaudioeffectsdk.jar \
    device/motorola/lyriq/dolby/prebuilt/motoaudioeffectsdk.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/motoaudioeffectsdk.xml \
    vendor/motorola/lyriq/proprietary/vendor/etc/dolby/dax-default.xml:$(TARGET_COPY_OUT_VENDOR)/etc/dolby/dax-default.xml \
    vendor/motorola/lyriq/proprietary/vendor/etc/init/dms-service.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/dms-service.rc \
    vendor/motorola/lyriq/proprietary/vendor/etc/vintf/manifest/dms-service.xml:$(TARGET_COPY_OUT_VENDOR)/etc/vintf/manifest/dms-service.xml

PRODUCT_COPY_FILES += \
    device/motorola/lyriq/dolby/privapp-permissions-com.dolby.daxservice.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-com.dolby.daxservice.xml \
    device/motorola/lyriq/dolby/privapp-permissions-com.motorola.sstservice.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-com.motorola.sstservice.xml \
    device/motorola/lyriq/dolby/feature-com.motorola.sstservice.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/feature-com.motorola.sstservice.xml
