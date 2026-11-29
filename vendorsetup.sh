# Join the MiuiCamera APK parts when the joined APK is missing or older than
# any part (for example after the parts were updated by a new extraction).
_miuicamera_dir=vendor/xiaomi/amethyst-miuicamera/proprietary/system/priv-app/MiuiCamera
if [ ! -f "$_miuicamera_dir/MiuiCamera.apk" ] || \
   [ -n "$(find "$_miuicamera_dir" -name 'MiuiCamera.part_*' -newer "$_miuicamera_dir/MiuiCamera.apk")" ]; then
    cat "$_miuicamera_dir"/MiuiCamera.part_* > "$_miuicamera_dir/MiuiCamera.apk"
fi
unset _miuicamera_dir
