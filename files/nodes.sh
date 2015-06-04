min='2.2.0'
curr=$(qemu-system-x86_64 --version | awk '{print $4}')
older=$(printf "$version\n$min\n" | sort -V | head -n1)

ips=('192.168.200.200'
     '192.168.200.201'
     '192.168.200.202'
)
quuids=('e30aa502-e48b-2a4e-8116-d4b09c0b89b3'
        '21c1c14f-ca81-2e4f-96cc-0ba6aa404a94'
	'11e48c3f-b13a-5e4a-b20e-b5b3ae6fd060'
)

# handle uuid endiannes changes in qemu/smbios/dmidecode, see
# https://bugzilla.redhat.com/show_bug.cgi?id=1152922
# and the fix
# https://lists.gnu.org/archive/html/qemu-devel/2014-10/msg03640.html
#
# which also affects the systemd-networkd generated mac for br0
if [[ $curr == $min || $older == $min ]]; then
    uuids=('02a50ae3-8be4-4e2a-8116-d4b09c0b89b3'
           '4fc1c121-81ca-4f2e-96cc-0ba6aa404a94'
           '3f8ce411-3ab1-4a5e-b20e-b5b3ae6fd060'
    )
    macs=('DE:AD:BE:EF:7F:20'
          'A6:59:45:B2:57:12'
          '6A:B1:9E:0F:F0:56'
    )
else
    echo "SMBIOS version is older than v2.6"
    uuids=(${quuids[*]})
    macs=('DE:AD:BE:EF:7F:20'
          'FA:86:83:AA:58:6B'
          'C6:85:44:7D:FA:88'
    )
fi

unset min curr older
