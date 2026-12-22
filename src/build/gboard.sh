#!/bin/bash
# Gboard Morphe patches (jasonwu1994/Gboard-patches, Morphe .mpp bundle).
# Gboard: arm64-v8a only, default patches.
source ./src/build/utils.sh

archs=("arm64-v8a")

Gboard_dl() {
	dl_gh "morphe-desktop" "MorpheApp" "latest"
	dl_patch_release "jasonwu1994/Gboard-patches"
}
1() {
	Gboard_dl
	# Patch Gboard: arm64-v8a only
	get_patches_key "gboard-morphe"
	get_apk_verified "com.google.android.inputmethod.latin" "gboard" "bundle" "arm64-v8a" || exit 1
	i=0; split_arch "gboard" "morphe"
	unset version lock_version
}
case "$1" in
    1)
        1
        ;;
esac
