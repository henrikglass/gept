divert(-1)

changequote(\[,\])dnl yolo

define(\[gept_YOLO\], define(\[gept_CMD\], \[esyscmd($1)\]))dnl
define(\[gept_UNYOLO\], define(\[gept_CMD\], \[esyscmd(firejail --noprofile --read-only=~/ --caps.drop=all --protocol=netlink --quiet \[$1\])\]))dnl
gept_UNYOLO

define(\[gept_EMBED\], \[gept_CMD(cat $1 | xxd -c 16 -i)\])dnl
define(\[gept_EMBED_LIM\], \[gept_CMD(cat $1 | xxd -c 16 -l $2 -i)\])dnl
define(\[gept_SIZEOF\], \[gept_CMD(stat -c %s $1)\])dnl
define(\[gept_PYTHON\], \[gept_CMD(python3 -c \['$1'\])\])dnl
define(\[gept_TIMESTAMP\], \[gept_CMD(printf "%s" "$(date +"%Y-%m-%d %H:%M:%S")")\])dnl

divert(0)dnl
