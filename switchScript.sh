#!/bin/bash
set -euo pipefail
set -E

### Credit to the Authors at https://rentry.org/CFWGuides
### Script created by Fraxalotl
### Mod by huangqian8

# -------------------------------------------

### Record the description of downloaded items, which will be used when generating description.txt
declare -a DESCRIPTION_LINES
record_item() { DESCRIPTION_LINES+=("${1} (${2:-unknown})"); }

### Create a few new folders for storing files
[ -d SwitchSD ] && rm -rf SwitchSD
[ -e description.txt ] && rm -rf description.txt

mkdir -p ./SwitchSD/atmosphere/config
mkdir -p ./SwitchSD/atmosphere/hosts
mkdir -p ./SwitchSD/atmosphere/contents/420000000007E51Anx-ovlloader
mkdir -p ./SwitchSD/atmosphere/contents/420000000007E51Bnx-ovlloader
mkdir -p ./SwitchSD/atmosphere/contents/0000000000534C56ReverseNX-RT
mkdir -p ./SwitchSD/atmosphere/contents/4200000000000010ldn_mitm
mkdir -p ./SwitchSD/atmosphere/contents/0100000000000352emuiibo
mkdir -p ./SwitchSD/atmosphere/contents/0100000000000F12Fizeau
mkdir -p ./SwitchSD/atmosphere/contents/420000000000000Bsys-patch
mkdir -p ./SwitchSD/atmosphere/contents/010000000000bd00MissionControl
mkdir -p ./SwitchSD/atmosphere/contents/00FF0000636C6BFFsys-clk
mkdir -p ./SwitchSD/atmosphere/contents/420000000057315AautoSAVE
mkdir -p ./SwitchSD/atmosphere/kips

mkdir -p ./SwitchSD/bootloader/payloads
mkdir -p ./SwitchSD/config/ultrahand/lang

mkdir -p ./SwitchSD/switch/Switch_90DNS_tester
mkdir -p ./SwitchSD/switch/DBI
mkdir -p ./SwitchSD/switch/NX-Shell
mkdir -p ./SwitchSD/switch/HekateToolbox
mkdir -p ./SwitchSD/switch/JKSV
mkdir -p ./SwitchSD/switch/Moonlight-Switch
mkdir -p ./SwitchSD/switch/NXThemesInstaller
mkdir -p ./SwitchSD/switch/SimpleModDownloader
mkdir -p ./SwitchSD/switch/NX-Activity-Log
mkdir -p ./SwitchSD/switch/Linkalho
mkdir -p ./SwitchSD/switch/.overlays
mkdir -p ./SwitchSD/switch/.packages
# mkdir -p ./SwitchSD/switch/Switchfin
# mkdir -p ./SwitchSD/switch/tencent-switcher-gui
# mkdir -p ./SwitchSD/switch/wiliwili
# mkdir -p ./SwitchSD/switch/HB-App-Store

cd SwitchSD

### atmosphere
latest_release_info=$(curl -sL https://api.github.com/repos/Atmosphere-NX/Atmosphere/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*atmosphere[^"]*.zip' | sed 's/"//g')
curl -sL "$download_url" -o atmosphere.zip && {
    echo -e "atmosphere download\033[32m success\033[0m."
    unzip -oq atmosphere.zip
    rm atmosphere.zip
    record_item "atmosphere" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "atmosphere download\033[31m failed\033[0m."

### fusee.bin
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*fusee.bin' | sed 's/"//g')
curl -sL "$download_url" -o fusee.bin && {
    echo -e "fusee download\033[32m success\033[0m."
    mv fusee.bin ./bootloader/payloads
    record_item "fusee.bin" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "fusee download\033[31m failed\033[0m."

### Hekate + Nyx CHS
latest_release_info=$(curl -sL https://api.github.com/repos/easyworld/hekate/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*hekate_ctcaer[^"]*_sc.zip' | sed 's/"//g')
curl -sL "$download_url" -o hekate.zip && {
    echo -e "Hekate + Nyx CHS download\033[32m success\033[0m."
    unzip -oq hekate.zip
    rm hekate.zip
    record_item "Hekate + Nyx CHS" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "Hekate + Nyx CHS download\033[31m failed\033[0m."

### Fetch Sigpatches from https://hackintendo.com/download/sigpatches
curl -sL https://raw.githubusercontent.com/huangqian8/SwitchPlugins/main/plugins/sigpatches.zip -o sigpatches.zip && {
    echo -e "sigpatches download\033[32m success\033[0m."
    unzip -oq sigpatches.zip
    rm sigpatches.zip
    record_item "sigpatches" "raw-main"
} || echo -e "sigpatches download\033[31m failed\033[0m."

### Fetch logo
curl -sL https://raw.githubusercontent.com/huangqian8/SwitchPlugins/main/theme/logo.zip -o logo.zip && {
    echo -e "logo download\033[32m success\033[0m."
    unzip -oq logo.zip
    rm logo.zip 
    rm bootloader/bootlogo.bmp
    record_item "logo" "raw-main"
} || echo -e "logo download\033[31m failed\033[0m."

### Fetch latest Lockpick_RCM.bin
latest_release_info=$(curl -sL https://api.github.com/repos/zdm65477730/Lockpick_RCMDecScots/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*Lockpick_RCM.bin' | sed 's/"//g')
curl -sL "$download_url" -o Lockpick_RCM.bin && {
    echo -e "Lockpick_RCM download\033[32m success\033[0m."
    mv Lockpick_RCM.bin ./bootloader/payloads
    record_item "Lockpick_RCM" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "Lockpick_RCM download\033[31m failed\033[0m."

### Fetch latest TegraExplorer.bin
latest_release_info=$(curl -sL https://api.github.com/repos/zdm65477730/TegraExplorer/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*TegraExplorer.bin' | sed 's/"//g')
curl -sL "$download_url" -o TegraExplorer.bin && {
    echo -e "TegraExplorer download\033[32m success\033[0m."
    mv TegraExplorer.bin ./bootloader/payloads
    record_item "TegraExplorer" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "TegraExplorer download\033[31m failed\033[0m."

### Fetch latest CommonProblemResolver.bin
latest_release_info=$(curl -sL https://api.github.com/repos/zdm65477730/CommonProblemResolver/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*CommonProblemResolver.bin' | sed 's/"//g')
curl -sL "$download_url" -o CommonProblemResolver.bin && {
    echo -e "CommonProblemResolver download\033[32m success\033[0m."
    mv CommonProblemResolver.bin ./bootloader/payloads
    record_item "CommonProblemResolver" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "CommonProblemResolver download\033[31m failed\033[0m."

### Fetch latest picofly_toolbox_0.2.bin from
curl -sL https://raw.github.com/JosiahJiang/SwitchScript/main/plugins/picofly_toolbox_0.2.bin -o picofly_toolbox_0.2.bin && {
    echo -e "picofly_toolbox download\033[32m success\033[0m."
    mv picofly_toolbox_0.2.bin ./bootloader/payloads
    record_item "picofly_toolbox" "v0.2"
} || echo -e "picofly_toolbox download\033[31m failed\033[0m."

### Fetch lastest Switch_90DNS_tester
# latest_release_info=$(curl -sL https://api.github.com/repos/meganukebmp/Switch_90DNS_tester/releases/latest)
# download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*Switch_90DNS_tester.nro' | sed 's/"//g')
# curl -sL "$download_url" -o Switch_90DNS_tester.nro && {
#     echo -e "Switch_90DNS_tester download\033[32m success\033[0m."
#     mv Switch_90DNS_tester.nro ./switch/Switch_90DNS_tester
# } || echo -e "Switch_90DNS_tester download\033[31m failed\033[0m."

curl -sL https://raw.github.com/JosiahJiang/SwitchScript/main/plugins/Switch_90DNS_tester.nro -o Switch_90DNS_tester.nro && {
    echo -e "Switch_90DNS_tester.nro download\033[32m success\033[0m."
    mv Switch_90DNS_tester.nro ./switch/Switch_90DNS_tester
    record_item "Switch_90DNS_tester" "v1.0.4"
} || echo -e "Switch_90DNS_tester.nro download\033[31m failed\033[0m."

### Fetch lastest DBI from https://github.com/rashevskyv/DBIPatcher/releases/
latest_release_info=$(curl -sL https://api.github.com/repos/rashevskyv/DBIPatcher/releases/latest)
download_url_1=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*DBI.nro' | sed 's/"//g')
download_url_2=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*translation_zhcn.bin' | sed 's/"//g')
curl -sL "$download_url_1" -o DBI.nro && 
curl -sL "$download_url_2" -o translation.bin && {
    echo -e "DBI download\033[32m success\033[0m."
    mv DBI.nro ./switch/DBI
    mv translation.bin ./switch/DBI
    record_item "DBI" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "DBI download\033[31m failed\033[0m."

### Fetch lastest Hekate-toolbox from https://github.com/WerWolv/Hekate-Toolbox/releases/latest
latest_release_info=$(curl -sL https://api.github.com/repos/WerWolv/Hekate-Toolbox/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*HekateToolbox.nro' | sed 's/"//g')
curl -sL "$download_url" -o HekateToolbox.nro && {
    echo -e "HekateToolbox download\033[32m success\033[0m."
    mv HekateToolbox.nro ./switch/HekateToolbox
    record_item "HekateToolbox" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "HekateToolbox download\033[31m failed\033[0m."

### Fetch lastest NX-Activity-Log
latest_release_info=$(curl -sL https://api.github.com/repos/zdm65477730/NX-Activity-Log/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*NX-Activity-Log.nro' | sed 's/"//g')
curl -sL "$download_url" -o NX-Activity-Log.nro && {
    echo -e "NX-Activity-Log download\033[32m success\033[0m."
    mv NX-Activity-Log.nro ./switch/NX-Activity-Log
    record_item "NX-Activity-Log" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "NX-Activity-Log download\033[31m failed\033[0m."

### Fetch lastest JKSV from https://github.com/J-D-K/JKSV/releases/latest
latest_release_info=$(curl -sL https://api.github.com/repos/J-D-K/JKSV/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*JKSV.nro' | sed 's/"//g')
curl -sL "$download_url" -o JKSV.nro && {
    echo -e "JKSV download\033[32m success\033[0m."
    mv JKSV.nro ./switch/JKSV
    record_item "JKSV" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "JKSV download\033[31m failed\033[0m."

### linkalho
curl -sL https://raw.github.com/JosiahJiang/SwitchScript/main/plugins/linkalho.nro -o linkalho.nro && {
    echo -e "linkalho.nro download\033[32m success\033[0m."
    mv linkalho.nro ./switch/Linkalho
    record_item "Linkalho" "v2.0.2"
} || echo -e "linkalho.nro download\033[31m failed\033[0m."

### Fetch lastest SimpleModDownloader from https://github.com/PoloNX/SimpleModDownloader/releases/latest
latest_release_info=$(curl -sL https://api.github.com/repos/PoloNX/SimpleModDownloader/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*SimpleModDownloader.nro' | sed 's/"//g')
curl -sL "$download_url" -o SimpleModDownloader.nro && {
    echo -e "SimpleModDownloader download\033[32m success\033[0m."
    mv SimpleModDownloader.nro ./switch/SimpleModDownloader
    record_item "SimpleModDownloader" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "SimpleModDownloader download\033[31m failed\033[0m."

### Fetch lastest NXModManager from https://github.com/TOM-BadEN/NX-Mod-Manager/releases
# latest_release_info=$(curl -sL https://api.github.com/repos/TOM-BadEN/NX-Mod-Manager/releases/latest)
# download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*NX-Mod-Manager.nro' | sed 's/"//g')
# curl -sL "$download_url" -o NX-Mod-Manager.nro && {
#     echo -e "NXModManager download\033[32m success\033[0m."
#     mkdir -p ./switch/NX-Mod-Manager
#     mv NX-Mod-Manager.nro ./switch/NX-Mod-Manager
#     record_item "NX-Mod-Manager" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
# } || echo -e "NXModManager download\033[31m failed\033[0m."

### Fetch lastest Moonlight from https://github.com/XITRIX/Moonlight-Switch/releases/latest
latest_release_info=$(curl -sL https://api.github.com/repos/XITRIX/Moonlight-Switch/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*Moonlight-Switch.nro' | sed 's/"//g')
curl -sL "$download_url" -o Moonlight-Switch.nro&& {
    echo -e "Moonlight download\033[32m success\033[0m."
    mv Moonlight-Switch.nro ./switch/Moonlight-Switch
    record_item "Moonlight-Switch" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "Moonlight download\033[31m failed\033[0m."

### Fetch NX-Shell
latest_release_info=$(curl -sL https://api.github.com/repos/zdm65477730/NX-Shell/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*NX-Shell.nro' | sed 's/"//g')
curl -sL "$download_url" -o NX-Shell.nro&& {
    echo -e "NX-Shell download\033[32m success\033[0m."
    mv NX-Shell.nro ./switch/NX-Shell
    record_item "NX-Shell" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "NX-Shell download\033[31m failed\033[0m."

### Fetch Sphaira From https://github.com/ITotalJustice/sphaira/releases/latest
latest_release_info=$(curl -sL https://api.github.com/repos/ITotalJustice/sphaira/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*sphaira.zip' | sed 's/"//g')
curl -sL "$download_url" -o sphaira.zip&& {
    echo -e "Sphaira download\033[32m success\033[0m."
    unzip -oq sphaira.zip
    rm sphaira.zip
    [ -d "nx2" ] && rm -rf nx2
    record_item "Sphaira" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "Sphaira download\033[31m failed\033[0m."

### Fetch lastest theme-patches from https://github.com/exelix11/theme-patches
git clone https://github.com/exelix11/theme-patches && {
    echo -e "theme-patches download\033[32m success\033[0m."
    mkdir themes
    mv -f theme-patches/systemPatches ./themes/
    rm -rf theme-patches
    record_item "theme-patches" "latest"
} || echo -e "theme-patches download\033[31m failed\033[0m."

### Fetch lastest NXThemesInstaller from https://github.com/exelix11/SwitchThemeInjector/releases/latest
latest_release_info=$(curl -sL https://api.github.com/repos/exelix11/SwitchThemeInjector/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*NXThemesInstaller.nro' | sed 's/"//g')
curl -sL "$download_url" -o NXThemesInstaller.nro && {
   echo -e "NXThemesInstaller download\033[32m success\033[0m."
   mv NXThemesInstaller.nro ./switch/NXThemesInstaller
   record_item "NXThemesInstaller" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "NXThemesInstaller download\033[31m failed\033[0m."

### Fetch lastest tencent-switcher-gui from https://github.com/CaiMiao/Tencent-switcher-GUI/releases/latest
# latest_release_info=$(curl -sL https://api.github.com/repos/CaiMiao/Tencent-switcher-GUI/releases/latest)
# download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*tencent-switcher-gui.nro' | sed 's/"//g')
# curl -sL "$download_url" -o tencent-switcher-gui.nro && {
#    echo -e "Tencent-switcher-GUI download\033[32m success\033[0m."
#    mv tencent-switcher-gui.nro ./switch/tencent-switcher-gui
# } || echo -e "Tencent-switcher-GUI download\033[31m failed\033[0m."

### Fetch lastest aio-switch-updater from https://github.com/HamletDuFromage/aio-switch-updater/releases/latest
# latest_release_info=$(curl -sL https://api.github.com/repos/HamletDuFromage/aio-switch-updater/releases/latest)
# download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*aio-switch-updater.zip' | sed 's/"//g')
# curl -sL "$download_url" -o aio-switch-updater.zip && {
#    echo -e "aio-switch-updater download\033[32m success\033[0m."
#    unzip -oq aio-switch-updater.zip
#    rm aio-switch-updater.zip
# } || echo -e "aio-switch-updater download\033[31m failed\033[0m."

### Fetch latest wiliwili from https://github.com/xfangfang/wiliwili/releases/latest
# download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*wiliwili-NintendoSwitch.zip' | sed 's/"//g')
# curl -sL "$download_url" -o wiliwili-NintendoSwitch.zip && {
#    echo -e "wiliwili download\033[32m success\033[0m."
#    unzip -oq wiliwili-NintendoSwitch.zip
#    mv wiliwili/wiliwili.nro ./switch/wiliwili
#    rm -rf wiliwili
#    rm wiliwili-NintendoSwitch.zip
# } || echo -e "wiliwili download\033[31m failed\033[0m."

### Fetch lastest Awoo Installer from https://github.com/Huntereb/Awoo-Installer/releases/latest
# latest_release_info=$(curl -sL https://api.github.com/repos/Huntereb/Awoo-Installer/releases/latest)
# download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*Awoo-Installer.zip' | sed 's/"//g')
# curl -sL "$download_url" -o Awoo-Installer.zip && {
#     echo -e "Awoo Installer download\033[32m success\033[0m."
#     unzip -oq Awoo-Installer.zip
#     rm Awoo-Installer.zip
# } || echo -e "Awoo Installer download\033[31m failed\033[0m."

### Fetch lastest Switchfin from https://github.com/dragonflylee/switchfin/releases/latest
# latest_release_info=$(curl -sL https://api.github.com/repos/dragonflylee/switchfin/releases/latest)
# download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*Switchfin.nro' | sed 's/"//g')
# curl -sL "$download_url" -o Switchfin.nro&& {
#    echo -e "Switchfin download\033[32m success\033[0m."
#    mv Switchfin.nro ./switch/Switchfin
# } || echo -e "Switchfin download\033[31m failed\033[0m."

### Fetch lastest hb-appstore from https://github.com/fortheusers/hb-appstore/releases/latest
# latest_release_info=$(curl -sL https://api.github.com/repos/fortheusers/hb-appstore/releases/latest)
# download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*appstore.nro' | sed 's/"//g')
# curl -sL "$download_url" -o appstore.nro&& {
#    echo -e "hb-appstore download\033[32m success\033[0m."
#    mv appstore.nro ./switch/HB-App-Store
# } || echo -e "hb-appstore download\033[31m failed\033[0m."

### Fetch daybreak_x
# curl -sL https://raw.githubusercontent.com/huangqian8/SwitchPlugins/main/plugins/daybreak_x.zip -o daybreak_x.zip
# if [ $? -ne 0 ]; then
#     echo -e "daybreak download\033[31m failed\033[0m."
# else
#     echo -e "daybreak download\033[32m success\033[0m."
#     unzip -oq daybreak_x.zip
#     rm daybreak_x.zip
# fi

### Fetch nx-ovlloader https://github.com/ppkantorski/nx-ovlloader/releases
latest_release_info=$(curl -sL https://api.github.com/repos/ppkantorski/nx-ovlloader/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*nx-ovlloader.zip' | sed 's/"//g')
curl -sL "$download_url" -o nx-ovlloader.zip&& {
    echo -e "nx-ovlloader download\033[32m success\033[0m."
    unzip -oq nx-ovlloader.zip
    rm nx-ovlloader.zip
    record_item "nx-ovlloader" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "nx-ovlloader download\033[31m failed\033[0m."

### Fetch lastest Ultrahand-Overlay
latest_release_info=$(curl -sL https://api.github.com/repos/zdm65477730/Ultrahand-Overlay/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*Ultrahand.zip' | sed 's/"//g')
curl -sL "$download_url" -o Ultrahand.zip&& {
    echo -e "Ultrahand-Overlay download\033[32m success\033[0m."
    unzip -oq Ultrahand.zip
    rm Ultrahand.zip
    record_item "Ultrahand-Overlay" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "Ultrahand-Overlay download\033[31m failed\033[0m."

### Fetch EdiZon
latest_release_info=$(curl -sL https://api.github.com/repos/zdm65477730/EdiZon-Overlay/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*EdiZon.zip' | sed 's/"//g')
curl -sL "$download_url" -o EdiZon.zip&& {
    echo -e "EdiZon download\033[32m success\033[0m."
    unzip -oq EdiZon.zip
    rm EdiZon.zip
    record_item "EdiZon" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "EdiZon download\033[31m failed\033[0m."

### Fetch ovl-sysmodules
latest_release_info=$(curl -sL https://api.github.com/repos/zdm65477730/ovl-sysmodules/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*ovl-sysmodules.zip' | sed 's/"//g')
curl -sL "$download_url" -o ovl-sysmodules.zip&& {
    echo -e "ovl-sysmodules download\033[32m success\033[0m."
    unzip -oq ovl-sysmodules.zip
    rm ovl-sysmodules.zip
    sed -i "s/powerControlEnabled=1/powerControlEnabled=0/g" config/ovl-sysmodules/config.ini
    record_item "ovl-sysmodules" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "ovl-sysmodules download\033[31m failed\033[0m."

### Fetch ReverseNX-RT
latest_release_info=$(curl -sL https://api.github.com/repos/zdm65477730/ReverseNX-RT/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*ReverseNX-RT.zip' | sed 's/"//g')
curl -sL "$download_url" -o ReverseNX-RT.zip&& {
    echo -e "ReverseNX-RT download\033[32m success\033[0m."
    unzip -oq ReverseNX-RT.zip
    rm ReverseNX-RT.zip
    record_item "ReverseNX-RT" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "ReverseNX-RT download\033[31m failed\033[0m."

### Fetch ldn_mitm
latest_release_info=$(curl -sL https://api.github.com/repos/zdm65477730/ldn_mitm/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*ldn_mitm.zip' | sed 's/"//g')
curl -sL "$download_url" -o ldn_mitm.zip&& {
    echo -e "ldn_mitm download\033[32m success\033[0m."
    unzip -oq ldn_mitm.zip
    rm ldn_mitm.zip
    rm -f atmosphere/contents/4200000000000010/flags/boot2.flag #disabled by default
    record_item "ldn_mitm" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "ldn_mitm download\033[31m failed\033[0m."

### Fetch emuiibo
latest_release_info=$(curl -sL https://api.github.com/repos/XorTroll/emuiibo/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*emuiibo.zip' | sed 's/"//g')
curl -sL "$download_url" -o emuiibo.zip&& {
    echo -e "emuiibo download\033[32m success\033[0m."
    unzip -oq emuiibo.zip
    cp -rf SdOut/* ./
    rm emuiibo.zip
    rm -rf SdOut
    record_item "emuiibo" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "emuiibo download\033[31m failed\033[0m."

### Fetch QuickNTP
latest_release_info=$(curl -sL https://api.github.com/repos/zdm65477730/QuickNTP/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*QuickNTP.zip' | sed 's/"//g')
curl -sL "$download_url" -o QuickNTP.zip&& {
    echo -e "QuickNTP download\033[32m success\033[0m."
    unzip -oq QuickNTP.zip
    rm QuickNTP.zip
    record_item "QuickNTP" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "QuickNTP download\033[31m failed\033[0m."

### Fetch Fizeau
latest_release_info=$(curl -sL https://api.github.com/repos/zdm65477730/Fizeau/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*Fizeau.zip' | sed 's/"//g')
curl -sL "$download_url" -o Fizeau.zip&& {
    echo -e "Fizeau download\033[32m success\033[0m."
    unzip -oq Fizeau.zip
    rm Fizeau.zip
    rm config/Fizeau/config.ini
    record_item "Fizeau" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "Fizeau download\033[31m failed\033[0m."

### Fetch sys-patch from https://github.com/impeeza/sys-patch/releases/latest
latest_release_info=$(curl -sL https://api.github.com/repos/zdm65477730/sys-patch/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*sys-patch.zip' | sed 's/"//g')
curl -sL "$download_url" -o sys-patch.zip&& {
    echo -e "sys-patch download\033[32m success\033[0m."
     unzip -oq sys-patch.zip
    rm sys-patch.zip
    record_item "sys-patch" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "sys-patch download\033[31m failed\033[0m."

### Fetch MissionControl from https://github.com/ndeadly/MissionControl/releases/latest
latest_release_info=$(curl -sL https://api.github.com/repos/ndeadly/MissionControl/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*MissionControl[^"]*.zip' | sed 's/"//g')
curl -sL "$download_url" -o MissionControl.zip&& {
    echo -e "MissionControl download\033[32m success\033[0m."
    unzip -oq MissionControl.zip
    rm MissionControl.zip
} || echo -e "MissionControl download\033[31m failed\033[0m."

### Fetch AutoSave from https://gitea.com/we1zard/OTA/releases/download/latest/autoSAVE.zip
curl -sL https://gitea.com/we1zard/OTA/releases/download/latest/autoSAVE.zip -o autoSAVE.zip&& {
    echo -e "autoSAVE download\033[32m success\033[0m."
    unzip -oq autoSAVE.zip
    rm autoSAVE.zip
    record_item "autoSAVE" "latest"
} || echo -e "autoSAVE download\033[31m failed\033[0m."

### Fetch Horizon-OC from https://github.com/Horizon-OC/Horizon-OC/releases/latest
latest_release_info=$(curl -sL https://api.github.com/repos/Horizon-OC/Horizon-OC/releases/latest)
download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*dist.zip' | sed 's/"//g')
curl -sL "$download_url" -o HOC.zip&& {
    echo -e "Horizon-OC download\033[32m success\033[0m."
    unzip -oq HOC.zip
    rm HOC.zip README.md
    record_item "Horizon-OC" "$(jq -r '.tag_name // "unknown"' <<< "$latest_release_info")"
} || echo -e "Horizon-OC download\033[31m failed\033[0m."

### Fetch sys-clk from https://github.com/retronx-team/sys-clk/releases/latest
# latest_release_info=$(curl -sL https://api.github.com/repos/zdm65477730/sys-clk/releases/latest)
# download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*sys-clk[^"]*.zip' | sed 's/"//g')
# curl -sL "$download_url" -o sys-clk.zip&& {
#    echo -e "sys-clk download\033[32m success\033[0m."
#    unzip -oq sys-clk.zip
#    rm sys-clk.zip
# } || echo -e "sys-clk download\033[31m failed\033[0m."

### Fetch sys-clk-oc from https://github.com/halop/OC_Toolkit_SC_EOS/releases/latest
# curl -sL https://api.github.com/repos/halop/OC_Toolkit_SC_EOS/releases/latest \
#   | grep -oP '"browser_download_url": "\Khttps://[^"]*sys-clk[^"]*.zip"' \
#   | sed 's/"//g' \
#   | xargs -I {} curl -sL {} -o sys-clk-oc.zip
# if [ $? -ne 0 ]; then
#     echo -e "sys-clk-oc download\033[31m failed\033[0m."
# else
#     echo -e "sys-clk-oc download\033[32m success\033[0m."
#     unzip -oq sys-clk-oc.zip
#     rm sys-clk-oc.zip
# fi

### Fetch lastest OC_Toolkit_SC_EOS from https://github.com/halop/OC_Toolkit_SC_EOS/releases/latest
# latest_release_info=$(curl -sL https://api.github.com/repos/halop/OC_Toolkit_SC_EOS/releases/latest)
# download_url_1=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*kip.zip' | sed 's/"//g')
# download_url_2=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*OC.Toolkit.zip' | sed 's/"//g')
# curl -sL "$download_url_1" -o kip.zip&&curl -sL "$download_url_2" -o OC.Toolkit.zip&& {
#     echo -e "OC_Toolkit_SC_EOS download\033[32m success\033[0m."
#     unzip -oq kip.zip -d ./atmosphere/kips/
#     unzip -oq OC.Toolkit.zip -d ./switch/.packages/
#     rm kip.zip
#     rm OC.Toolkit.zip
# } || echo -e "OC_Toolkit_SC_EOS download\033[31m failed\033[0m."

### Fetch StatusMonitor
# latest_release_info=$(curl -sL https://api.github.com/repos/zdm65477730/Status-Monitor-Overlay/releases/latest)
# download_url=$(echo "$latest_release_info" | grep -oP '"browser_download_url": "\Khttps://[^"]*StatusMonitor.zip' | sed 's/"//g')
# curl -sL "$download_url" -o StatusMonitor.zip&& {
#     echo -e "StatusMonitor download\033[32m success\033[0m."
#     unzip -oq StatusMonitor.zip
#     rm StatusMonitor.zip
# } || echo -e "StatusMonitor download\033[31m failed\033[0m."

### generate description.txt
printf "%s\n" "${DESCRIPTION_LINES[@]}" >> "../description.txt"

### Rename hekate_ctcaer_*.bin to payload.bin
find . -name "*hekate_ctcaer*" -exec mv {} payload.bin \;
if [ $? -ne 0 ]; then
    echo -e "Rename hekate_ctcaer_*.bin to payload.bin\033[31m failed\033[0m."
else
    echo -e "Rename hekate_ctcaer_*.bin to payload.bin\033[32m success\033[0m."
fi

### Write hekate_ipl.ini in /bootloader/
cat > ./bootloader/hekate_ipl.ini << ENDOFFILE
[config]
autoboot=2
autoboot_list=0
bootwait=3
backlight=100
noticker=0
autohosoff=1
autonogc=1
updater2p=0
bootprotect=0

{大气层-自动识别}
[Fusee]
icon=bootloader/res/icon_ams.bmp
payload=bootloader/payloads/fusee.bin

{大气层-虚拟系统-超频}
[CFW (emuMMC) - HOC]
emummcforce=1
fss0=atmosphere/package3
kip1=atmosphere/kips/hoc.kip
secmon=atmosphere/exosphere.bin
atmosphere=1
icon=bootloader/res/icon_Atmosphere_emunand.bmp
id=cfw-emu-hoc

{大气层-虚拟系统-不超频}
[CFW (emuMMC)]
emummcforce=1
fss0=atmosphere/package3
atmosphere=1
icon=bootloader/res/icon_Atmosphere_emunand.bmp
id=cfw-emu

# {大气层-真实系统}
# [CFW (sysMMC)]
# emummc_force_disable=1
# fss0=atmosphere/package3
# atmosphere=1
# icon=bootloader/res/icon_Atmosphere_sysnand.bmp
# id=cfw-sys

{机身正版系统}
[Stock SysNAND]
emummc_force_disable=1
fss0=atmosphere/package3
icon=bootloader/res/icon_stock.bmp
stock=1
id=ofw-sys
ENDOFFILE
if [ $? -ne 0 ]; then
    echo -e "Writing hekate_ipl.ini in ./bootloader/ directory\033[31m failed\033[0m."
else
    echo -e "Writing hekate_ipl.ini in ./bootloader/ directory\033[32m success\033[0m."
fi

### write exosphere.ini in root of SD Card
cat > ./exosphere.ini << ENDOFFILE
[exosphere]
debugmode=1
debugmode_user=0
disable_user_exception_handlers=0
enable_user_pmu_access=0
; 控制真实系统启用隐身模式。
blank_prodinfo_sysmmc=1
; 控制虚拟系统启用隐身模式。
blank_prodinfo_emummc=1
allow_writing_to_cal_sysmmc=0
log_port=0
log_baud_rate=115200
log_inverted=0
ENDOFFILE
if [ $? -ne 0 ]; then
    echo -e "Writing exosphere.ini in root of SD card\033[31m failed\033[0m."
else
    echo -e "Writing exosphere.ini in root of SD card\033[32m success\033[0m."
fi

### Write emummc.txt & sysmmc.txt in /atmosphere/hosts
cat > ./atmosphere/hosts/emummc.txt << ENDOFFILE
# 屏蔽任天堂服务器
127.0.0.1 *nintendo.*
127.0.0.1 *nintendo-europe.com
127.0.0.1 *nintendoswitch.*
127.0.0.1 ads.doubleclick.net
127.0.0.1 s.ytimg.com
127.0.0.1 ad.youtube.com
127.0.0.1 ads.youtube.com
127.0.0.1 clients1.google.com
207.246.121.77 *conntest.nintendowifi.net
207.246.121.77 *ctest.cdn.nintendo.net
69.25.139.140 *ctest.cdn.n.nintendoswitch.cn
95.216.149.205 *conntest.nintendowifi.net
95.216.149.205 *ctest.cdn.nintendo.net
95.216.149.205 *90dns.test
ENDOFFILE
cp ./atmosphere/hosts/emummc.txt ./atmosphere/hosts/sysmmc.txt
if [ $? -ne 0 ]; then
    echo -e "Writing emummc.txt and sysmmc.txt in ./atmosphere/hosts\033[31m failed\033[0m."
else
    echo -e "Writing emummc.txt and sysmmc.txt in ./atmosphere/hosts\033[32m success\033[0m."
fi

### Write boot.ini in root of SD Card
cat > ./boot.ini << ENDOFFILE
[payload]
file=payload.bin
ENDOFFILE
if [ $? -ne 0 ]; then
    echo -e "Writing boot.ini in root of SD card\033[31m failed\033[0m."
else
    echo -e "Writing boot.ini in root of SD card\033[32m success\033[0m."
fi

### Write override_config.ini in /atmosphere/config
cat > ./atmosphere/config/override_config.ini << ENDOFFILE
[hbl_config]
program_id_0=010000000000100D
override_address_space=39_bit
; 按住R键点击相册进入HBL自制软件界面。
override_key_0=R
ENDOFFILE
if [ $? -ne 0 ]; then
    echo -e "Writing override_config.ini in ./atmosphere/config\033[31m failed\033[0m."
else
    echo -e "Writing override_config.ini in ./atmosphere/config\033[32m success\033[0m."
fi

### Write system_settings.ini in /atmosphere/config
cat > ./atmosphere/config/system_settings.ini << ENDOFFILE
; =============================================
; Atmosphere 防封禁核心配置文件
; =============================================

[eupld]
; 禁用错误报告上传
upload_enabled = u8!0x0

[ro]
; 放宽NRO验证限制，便于自制软件运行
ease_nro_restriction = u8!0x1

[atmosphere]
; 金手指默认关闭，按需开启更安全
dmnt_cheats_enabled_by_default = u8!0x0
; 如果你希望大气记住你上次金手指状态，请删除下方；号
; dmnt_always_save_cheat_toggles = u8!0x1
; 崩溃10秒后自动重启 (10000毫秒)
fatal_auto_reboot_interval = u64!0x2710
; 启用DNS屏蔽，阻止连接任天堂服务器
enable_dns_mitm = u8!0x1
add_defaults_to_dns_hosts = u8!0x1
; 虚拟系统使用外部蓝牙配对
enable_external_bluetooth_db = u8!0x1

[usb]
; 强制开启USB 3.0
usb30_force_enabled = u8!0x1

[tc]
; 温控设置
sleep_enabled = u8!0x0

; =============================================
; 🛡 防封禁核心配置 - 禁用所有任天堂服务
; =============================================

[bgtc]
; 禁用所有后台任务
enable_halfawake = u32!0x0
minimum_interval_normal = u32!0x7FFFFFFF
minimum_interval_save = u32!0x7FFFFFFF

[npns]
; 禁用新闻推送服务
background_processing = u8!0x0
sleep_periodic_interval = u32!0x7FFFFFFF

[ns.notification]
; 完全禁用系统更新检查和服务通信
enable_download_task_list = u8!0x0
enable_network_update = u8!0x0
enable_request_on_cold_boot = u8!0x0
retry_interval_min = u32!0x7FFFFFFF

[account]
; 禁用账户验证和许可证检查
na_required_for_network_service = u8!0x0
na_license_verification_enabled = u8!0x0

[capsrv]
; 禁用截图和录像验证
enable_album_screenshot_filedata_verification = u8!0x0
enable_album_movie_filehash_verification = u8!0x0

[friends]
; 禁用好友后台服务
background_processing = u8!0x0

[prepo]
; 禁用数据统计上报
transmission_interval_min = u32!0x7FFFFFFF
save_system_report = u8!0x0

[olsc]
; 禁用云存档服务
default_auto_upload_global_setting = u8!0x0
default_auto_download_global_setting = u8!0x0

[ns.rights]
; 跳过账户验证（重要权限检查）
skip_account_validation_on_rights_check = u8!0x1

; =============================================
; ⚡ 性能优化配置
; =============================================

[account.daemon]
; 延长账户服务间隔
background_awaking_periodicity = u32!0x7FFFFFFF

[notification.presenter]
; 禁用通知重试
connection_retry_count = u32!0x0

[systemupdate]
; 禁用系统更新重试
bgnup_retry_seconds = u32!0x7FFFFFFF

[pctl]
; 延长家长控制检查间隔
intermittent_task_interval_seconds = u32!0x7FFFFFFF
ENDOFFILE
if [ $? -ne 0 ]; then
    echo -e "Writing system_settings.ini in ./atmosphere/config\033[31m failed\033[0m."
else
    echo -e "Writing system_settings.ini in ./atmosphere/config\033[32m success\033[0m."
fi

### Write package.ini in /switch/.packages
cat > ./switch/.packages/package.ini << ENDOFFILE
[*Reboot To]
[*Boot Entry]
ini_file_source /bootloader/hekate_ipl.ini
filter config
reboot boot '{ini_file_source(*)}'
[hekate - ]
reboot HEKATE
[hekate UMS - ]
reboot UMS

[Commands]
[Shutdown - ]
;hold=true
shutdown
ENDOFFILE
if [ $? -ne 0 ]; then
    echo -e "Writing package.ini in ./switch/.packages\033[31m failed\033[0m."
else
    echo -e "Writing package.ini in ./switch/.packages\033[32m success\033[0m."
fi

### Delete unneeded files
rm -f switch/haze.nro
rm -f switch/reboot_to_payload.nro

### Delete boot2.flag
rm -f atmosphere/contents/420000000057315A/flags/boot2.flag #AutoSave
rm -f atmosphere/contents/4200000000000010/flags/boot2.flag #ldn_mitm
rm -f atmosphere/contents/010000000000bd00/flags/boot2.flag #MissionControl

# -------------------------------------------

echo ""
echo -e "\033[32mYour Switch SD card is prepared!\033[0m"