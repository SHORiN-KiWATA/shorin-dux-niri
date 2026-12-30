#!/usr/bin/env bash
# 做一套跟着壁纸变色的图标，由 matugen 填好颜色以后运行：文件夹、单色的小图标和文件上的
# 角标用 Papirus 的，放在 gtk-folder/Papirus 里；回收站、网络和文件类型用 Adwaita 的，
# 配色和 gtk-folder/recolor.sh 一样。其余的图标都用 Adwaita 和程序自己的。

# mix <颜色> <另一种> <百分之几>：在第一种里混进第二种。
mix() {
    local a=$((16#${1#\#})) b=$((16#${2#\#})) s out=0
    for s in 16 8 0; do out=$((out << 8 | ((a >> s & 255) * (100 - $3) + (b >> s & 255) * $3 + 50) / 100)); done
    printf '#%06x' $out
}
# 文件夹的面 FRONT（原 #5294e2）、后面的背板 BACK（原 #4877b1）、上面的小符号 MARK（原 #1d344f），其余是回收站和文件类型的。
# 和流月桌面的图标用同一套颜色，深色和浅色分开配。
<* if {{is_dark_mode}} *>
FRONT="{{colors.secondary.dark.hex}}"
BACK="{{colors.secondary_container.dark.hex}}"
MARK="{{colors.on_secondary.dark.hex}}"
MAIN="{{colors.secondary_fixed_dim.default.hex}}"
LIGHT="{{colors.secondary.default.hex}}"
SHADOW="{{colors.secondary_container.default.hex}}"
DEEP="{{colors.on_secondary.default.hex}}"
ACCENT="{{colors.secondary.dark.hex}}"
ACCENT_PALE="{{colors.secondary_fixed.default.hex}}"
ACCENT_LIGHT="{{colors.secondary_fixed.default.hex}}"
ACCENT_SHADOW=$(mix "{{colors.secondary.dark.hex}}" "{{colors.secondary_container.dark.hex}}" 50)
ACCENT_DEEP="{{colors.secondary_container.dark.hex}}"
GROUND="{{colors.surface_container.default.hex}}"
OUTLINE="{{colors.outline.default.hex}}"
<* else *>
FRONT=$(mix "{{colors.inverse_primary.default.hex}}" "{{colors.primary.default.hex}}" 20)
BACK="{{colors.primary.default.hex}}"
MARK="{{colors.on_primary.dark.hex}}"
MAIN="{{colors.primary.default.hex | lighten: 8.0}}"
LIGHT="{{colors.primary.default.hex | lighten: 15.0}}"
SHADOW="{{colors.on_primary.dark.hex}}"
DEEP="{{colors.on_primary.dark.hex}}"
ACCENT=$(mix "{{colors.inverse_primary.default.hex}}" "{{colors.primary.default.hex}}" 20)
ACCENT_PALE="{{colors.secondary_container.default.hex}}"
ACCENT_LIGHT=$(mix "{{colors.inverse_primary.default.hex}}" "{{colors.primary.default.hex}}" 5)
ACCENT_SHADOW=$(mix "{{colors.inverse_primary.default.hex}}" "{{colors.primary.default.hex}}" 60)
ACCENT_DEEP="{{colors.primary.default.hex}}"
GROUND="{{colors.surface_container.default.hex}}"
OUTLINE="{{colors.outline.default.hex}}"
<* endif *>

# Papirus 的每一套：目录 种类 大小 从多大 到多大。一套管一段尺寸，合起来没有空缺。
SETS=(
    "places/22 Places 22 8 22" "places/24 Places 24 23 28" "places/32 Places 32 29 40"
    "places/48 Places 48 41 56" "places/64 Places 64 57 512"
    "symbolic/16 Actions 16 8 20" "symbolic/24 Actions 24 21 512"
    "emblems/16 Emblems 16 8 20" "emblems/24 Emblems 24 21 36" "emblems/48 Emblems 48 37 512"
)

PAPER="#fafafa"
WHITE="#ffffff"
GREY="#f0f0f0"

ICONS="$HOME/.local/share/icons"
TEMPLATES="$HOME/.config/matugen/templates/gtk-folder"
PAPIRUS="$TEMPLATES/Papirus"
OWN="$TEMPLATES/Adwaita-Matugen/scalable"
TYPES="/usr/share/icons/Adwaita/scalable/mimetypes"
[[ -d "$PAPIRUS" ]] || { echo "没有找到图标：$PAPIRUS" >&2; exit 1; }

# GTK 按主题的名字缓存，所以 A、B 两个轮着用。
THEME="Papirus-Matugen-A"
[[ "$(gsettings get org.gnome.desktop.interface icon-theme)" == "'$THEME'" ]] && THEME="Papirus-Matugen-B"
TARGET="$ICONS/$THEME"

rm -rf "${TARGET:?}"
mkdir -p "$TARGET"
cp -r "$PAPIRUS"/{places,symbolic,emblems} "$TARGET/"
section() { printf '\n[%s]\nContext=%s\nSize=%s\nMinSize=%s\nMaxSize=%s\nType=Scalable\n' "$@"; }
{
    printf '[Icon Theme]\nName=%s\nInherits=Adwaita,AdwaitaLegacy,hicolor\nDirectories=' "$THEME"
    printf '%s,' "${SETS[@]%% *}"
    printf 'places/any,mimetypes\n'
    for set in "${SETS[@]}"; do section $set; done
    section places/any Places 128 8 512
    section mimetypes MimeTypes 128 8 512
} > "$TARGET/index.theme"
find "$TARGET/places" -type f -name '*.svg' -print0 |
    xargs -0 sed -i "s/#5294e2/$FRONT/gI; s/#4877b1/$BACK/gI; s/#1d344f/$MARK/gI"

# recolor <文件> <原来的颜色> <换成的颜色> …
recolor() {
    local file="$TARGET/$1.svg" rules=""
    shift
    while (($#)); do rules+="s/$1/$2/gI;"; shift 2; done
    [[ -f "$file" ]] && sed -i "$rules" "$file"
}

mkdir -p "$TARGET/places/any"
cp "$OWN"/places/{user-trash,user-bookmarks,network-server,network-workgroup}.svg "$OWN/status/user-trash-full.svg" "$TARGET/places/any/"
# 桶身、桶口的边和里面、回收的标志各是各的颜色，里面的纸团不动。
for name in user-trash user-trash-full; do
    sed -i -e "/id=\"g\"/,/<\/linearGradient>/{s/#deddda/$ACCENT/gI; s/#e[ef]e[de]e[cd]/$ACCENT_LIGHT/gI; s/#c3c2bc/$ACCENT/gI}" \
        -e "/id=\"j\"/,/<\/linearGradient>/s/#77767b/$BACK/gI" \
        -e "/id=\"p\"/,/<\/linearGradient>/s/#[0-9a-f]\{6\}/$MARK/gI" \
        -e "/d=\"m 24 8 /s/#f6f5f4/$ACCENT_LIGHT/I; /d=\"m 24 12 /s/#9a9996/$ACCENT_SHADOW/I" \
        -e "/d=\"m \(64 58\|70 84\|53 71\.48\)/s/#ffffff/$MARK/I" "$TARGET/places/any/$name.svg"
    recolor places/any/$name '#2ec27e' "$ACCENT" '#42d390' "$ACCENT_LIGHT" '#26a269' "$ACCENT_SHADOW" '#26a168' "$ACCENT_SHADOW"
done
for name in network-server network-workgroup; do
    recolor places/any/$name '#62a0ea' "$ACCENT_LIGHT" '#1c71d8' "$ACCENT" '#c0bfbc' "$ACCENT" '#1a5fb4' "$ACCENT_SHADOW" \
        '#14498a' "$ACCENT_SHADOW" '#9a9996' "$ACCENT_SHADOW" '#77767b' "$SHADOW" '#241f31' "$SHADOW" '#3d3846' "$SHADOW"
done
<* if {{is_dark_mode}} *><* else *># 硬盘的图标几乎是白的，浅色底上看不见。
cp -L /usr/share/icons/Adwaita/scalable/devices/drive-harddisk.svg "$TARGET/places/any/"
recolor places/any/drive-harddisk '#f9f9f8' "$FRONT" '#f6f5f4' "$FRONT" '#deddda' "$FRONT" '#dfddd9' "$FRONT" '#d5d3cf' "$FRONT" '#949390' "$BACK" '#424048' "$BACK"
<* endif *>recolor places/any/user-bookmarks '#a4caee' "$FRONT" '#438de6' "$BACK" '#62a0ea' "$BACK" '#afd4ff' "$FRONT" '#c0d5ea' "$FRONT"

if [[ -d "$TYPES" ]]; then
    mkdir -p "$TARGET/mimetypes"
    cp -L "$TYPES"/*.svg "$TARGET/mimetypes/"
    cp -L "$OWN"/mimetypes/*.svg "$TARGET/mimetypes/" 2>/dev/null || true # 改过的几个用改过的
    rm -f "$TARGET"/mimetypes/inode-*.svg # 文件夹在上面
    for name in text-x-script application-x-executable; do
        recolor mimetypes/$name '#3584e4' "$SHADOW" '#9[89]c1f1' "$LIGHT" '#62a0ea' "$GREY" '#1c71d8' "$SHADOW" \
            '#1a5fb4' "$DEEP" '#d7e8fc' "$WHITE" '#b3d3f9' "$WHITE"
    done
    recolor mimetypes/application-x-addon '#3584e4' "$MAIN" '#62a0ea' "$LIGHT" '#98c1f1' "$LIGHT" '#1c71d8' "$SHADOW" '#1a5fb4' "$DEEP"
    recolor mimetypes/text-html '#f6f5f4' "$PAPER" '#b3d3f9' "$GREY" '#d7e8fc' "$GREY" '#62a0ea' "$SHADOW" \
        '#3584e4' "$SHADOW" '#99c1f1' "$LIGHT" '#1c71d8' "$DEEP" '#1a5fb4' "$GROUND"
    recolor mimetypes/font-x-generic '#3584e4' "$SHADOW" '#1a5fb4' "$DEEP"
    recolor mimetypes/x-office-document '#f6f5f4' "$PAPER" '#50db81' "$ACCENT" '#8ff0a4' "$ACCENT" '#4a86cf' "$MAIN" \
        '#87bae1' "$ACCENT" '#d7e8fc' "$WHITE" '#b3d3f9' "$WHITE"
    recolor mimetypes/x-office-presentation '#4a86cf' "$MAIN" '#1a5fb4' "$SHADOW" '#50db81' "$ACCENT" '#26a269' "$ACCENT_SHADOW" \
        '#f6f5f4' "$PAPER" '#ffffff' "$PAPER" '#414140' "$OUTLINE" '#949390' "$OUTLINE" '#d7e8fc' "$WHITE"
    recolor mimetypes/audio-x-generic '#1a6842' "$ACCENT_DEEP" '#26a269' "$ACCENT_SHADOW" '#2d\(bd7d\|c47e\)' "$ACCENT" \
        '#33d17a' "$ACCENT" '#38\(ec8b\|f39d\)' "$ACCENT_LIGHT" '#8ff0a4' "$ACCENT_PALE"
fi

gsettings set org.gnome.desktop.interface icon-theme "$THEME"
flatpak override --user --env=ICON_THEME="$THEME" 2>/dev/null || true
