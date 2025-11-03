#overwrite aldarion

nano /etc/dhcp/dhcpd.conf

default-lease-time 600;
max-lease-time 3600;
authoritative;

# Subnet Keluarga Manusia (192.235.1.0/24)
subnet 192.235.1.0 netmask 255.255.255.0 {
    range 192.235.1.6 192.235.1.34;
    range 192.235.1.68 192.235.1.94;
    default-lease-time 1800;
    max-lease-time 3600;
    option routers 192.235.1.1;
    option broadcast-address 192.168.2.255;
    option domain-name-servers 192.168.122.1;
}

# Subnet Keluarga Peri (192.235.2.0/24)
subnet 192.235.2.0 netmask 255.255.255.0 {
    range 192.235.2.35 192.235.2.67;
    range 192.235.2.96 192.235.2.121;
    default-lease-time 600;
    max-lease-time 3600;
    option routers 192.235.2.1;
    option broadcast-address 192.168.2.255;
    option domain-name-servers 192.168.122.1;
}

# Subnet Khamul (Static / tidak dikelola DHCP)
subnet 192.235.3.0 netmask 255.255.255.0 {
    option routers 192.235.3.1;
    option domain-name-servers 192.168.122.1;
}

# Reservasi khusus Khamul (jika mau di-DHCP-kan tapi fixed)
host khamul {
    hardware ethernet 02:42:09:f3:1d:00; 
    fixed-address 192.235.3.95;
}

subnet 192.235.4.0 netmask 255.255.255.0 {
    option routers 192.235.4.1;
    option subnet-mask 255.255.255.0;
    option broadcast-address 192.235.4.255;
    option domain-name-servers 192.168.122.1;
}

service isc-dhcp-server restart


#testing
#pilih node untuk subnet manusia dan peri
#pastikan dhcp active, baik server maupun relay
service isc-dhcp-relay restart

# Lanjut ke node subnet
dhclient -r eth0  # release
dhclient -v eth0  # request DHCP baru

# Periksa:

ip addr show eth0

# Cek file lease

cat /var/lib/dhcp/dhclient.leases
cat /var/lib/dhcp/dhclient.leases | grep lease
