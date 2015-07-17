min='2.2.0'
curr=$(qemu-system-x86_64 --version | awk '{print $4}')
older=$(printf "$curr\n$min\n" | sort -V | head -n1)

quuids=('b8779711-5010-0042-a200-82ef5ce5bcaf'
        'b8779711-5010-0142-a201-82ef5ce5bcaf'
        'b8779711-5010-0242-a202-82ef5ce5bcaf'
)
uuids=('119777b8-1050-4200-a200-82ef5ce5bcaf'
       '119777b8-1050-4201-a201-82ef5ce5bcaf'
       '119777b8-1050-4202-a202-82ef5ce5bcaf'
)

# handle uuid endiannes changes in qemu/smbios/dmidecode, see
# https://bugzilla.redhat.com/show_bug.cgi?id=1152922
# and the fix
# https://lists.gnu.org/archive/html/qemu-devel/2014-10/msg03640.html
if ! [[ $curr == $min || $older == $min ]]; then
    echo "SMBIOS version is older than v2.6"
    uuids=(${quuids[*]})
fi
unset min curr older

macs=('DE:AD:BE:EF:02:00'
      'DE:AD:BE:EF:02:01'
      'DE:AD:BE:EF:02:02'
)
ips=('192.168.200.200'
     '192.168.200.201'
     '192.168.200.202'
)
