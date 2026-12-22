#!/bin/bash
# Cossale community Reseam patches (git.reseam.app/reseam-community/cossale-patches).
# Proton VPN: arm64-v8a only, default patches.
source ./src/build/utils.sh

archs=("arm64-v8a")

Cossale_dl() {
	dl_patch_release "https://git.reseam.app/reseam-community/cossale-patches"
	dl_gh "reseam" "Reseam" "latest"
}
1() {
	Cossale_dl
	# Patch Proton VPN: arm64-v8a only
	get_patches_key "protonvpn-cossale"
	get_apk_verified "ch.protonvpn.android" "protonvpn" "bundle" "arm64-v8a" || exit 1
	i=0; split_arch "protonvpn" "cossale"
	unset version lock_version
}
case "$1" in
    1)
        1
        ;;
esac
