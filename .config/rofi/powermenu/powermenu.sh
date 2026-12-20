#!/bin/bash

# Options
shutdown='󰐥'
reboot='󰜉'
windows='󰍲'
lock='󰌾'
suspend='󰒲'
logout='󰍃'

# UEFI entries are readable without root on this machine; only writing BootNext needs it.
find_windows_boot_id() {
    local entries
    entries=$(LC_ALL=C /usr/bin/efibootmgr -v 2>/dev/null) || return 1
    LC_ALL=C awk '/^Boot[[:xdigit:]][[:xdigit:]][[:xdigit:]][[:xdigit:]]\*[[:space:]]+Windows Boot Manager([[:space:]]|$)/ {
        print substr($0, 5, 4)
        exit
    }' <<< "$entries"
}

rofi_cmd() {
    rofi -dmenu -no-custom \
        -p "󰐥" \
        -mesg "POWER MENU" \
        -theme "$HOME/.config/rofi/powermenu/theme.rasi"
}

options=("$shutdown" "$reboot" "$logout" "$suspend" "$lock" "$windows")

# Actions
chosen=$(printf '%s\n' "${options[@]}" | rofi_cmd) || exit 0
case "$chosen" in
    $shutdown)
		systemctl poweroff
        ;;
    $reboot)
		systemctl reboot
        ;;
    $windows)
        if ! windows_boot_id=$(find_windows_boot_id) || [[ -z $windows_boot_id ]]; then
            notify-send -u critical 'Windows' '无法读取或找不到已启用的 Windows Boot Manager，未重启。'
            exit 1
        fi
        if ! pkexec /usr/bin/efibootmgr -n "$windows_boot_id"; then
            notify-send -u critical 'Windows' '未能设置一次性 UEFI 启动项（授权取消或写入失败），未重启。'
        elif ! systemctl reboot; then
            notify-send -u critical 'Windows' '重启失败，但 BootNext 已设置，下次重启仍会尝试进入 Windows。'
        fi
        ;;
    $lock)
        hyprlock
        ;;
    $suspend)
		wpctl set-mute @DEFAULT_AUDIO_SINK@ 1
		systemctl suspend
        ;;
    $logout)
		hyprctl dispatch exit
        ;;
esac
