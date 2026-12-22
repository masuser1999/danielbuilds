#!/bin/bash
# MadKarma community Reseam patches (git.reseam.app/reseam-community/madkarma-patches).
# Google Photos: arm64-v8a only, default patches.
source ./src/build/utils.sh

archs=("arm64-v8a")

MadKarma_dl() {
	dl_patch_release "https://git.reseam.app/reseam-community/madkarma-patches"
	dl_gh "reseam" "Reseam" "latest"
}
1() {
	MadKarma_dl
	# Patch Google Photos: arm64-v8a only
	get_patches_key "google-photos-madkarma"
	get_apk_verified "com.google.android.apps.photos" "google-photos" "bundle" "arm64-v8a" || exit 1
	i=0; split_arch "google-photos" "madkarma"
	unset version lock_version
}
case "$1" in
    1)
        1
        ;;
esac
