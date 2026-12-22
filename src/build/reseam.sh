#!/bin/bash
# Reseam build: 6 apps, arm64-v8a only, default patches.
# Stock APK download: get_apk_verified (verified cache -> APKPure -> APKMirror -> Uptodown -> APKCUBE).
# Pilot: only target 1 (YouTube) is enabled in src/etc/providers.json.
# To enable another app later, add its line to the Reseam "targets" object
# in src/etc/providers.json, for example:
#   "2": "YouTube Music",
#   "3": "Reddit",
#   "4": "Twitter",
#   "5": "Pinterest",
#   "6": "Instagram",
source ./src/build/utils.sh

# Only arm64-v8a is built for every Reseam app.
archs=("arm64-v8a")

Reseam_dl(){
	dl_patch_release "Reseam/patches"
	dl_gh "reseam" "Reseam" "latest"
}
1() {
	Reseam_dl
	# Patch YouTube: arm64-v8a only
	get_patches_key "youtube-reseam"
	get_apk_verified "com.google.android.youtube" "youtube" "apk" "arm64-v8a" || exit 1
	i=0; split_arch "youtube" "reseam"
	unset version lock_version
}
2() {
	Reseam_dl
	# Patch YouTube Music: arm64-v8a only
	get_patches_key "youtube-music-reseam"
	get_apk_verified "com.google.android.apps.youtube.music" "youtube-music" "apk" "arm64-v8a" || exit 1
	i=0; split_arch "youtube-music" "reseam"
	unset version lock_version
}
3() {
	Reseam_dl
	# Patch Reddit: arm64-v8a only
	get_patches_key "reddit-reseam"
	get_apk_verified "com.reddit.frontpage" "reddit" "bundle" "arm64-v8a" || exit 1
	i=0; split_arch "reddit" "reseam"
	unset version lock_version
}
4() {
	Reseam_dl
	# Patch Twitter: arm64-v8a only
	get_patches_key "twitter-reseam"
	get_apk_verified "com.twitter.android" "twitter" "bundle" "arm64-v8a" || exit 1
	i=0; split_arch "twitter" "reseam"
	unset version lock_version
}
5() {
	Reseam_dl
	# Patch Pinterest: arm64-v8a only
	get_patches_key "pinterest-reseam"
	get_apk_verified "com.pinterest" "pinterest" "apk" "arm64-v8a" || exit 1
	i=0; split_arch "pinterest" "reseam"
	unset version lock_version
}
6() {
	Reseam_dl
	# Patch Instagram: arm64-v8a only
	get_patches_key "instagram-reseam"
	get_apk_verified "com.instagram.android" "instagram" "bundle" "arm64-v8a" "120-640dpi" "Android 9.0+" || exit 1
	i=0; split_arch "instagram" "reseam"
	unset version lock_version
}
case "$1" in
    1)
        1
        ;;
    2)
        2
        ;;
    3)
        3
        ;;
    4)
        4
        ;;
    5)
        5
        ;;
    6)
        6
        ;;
esac
