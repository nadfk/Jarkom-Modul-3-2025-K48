#Durin
apt update && apt install isc-dhcp-relay -y
nano /etc/default/isc-dhcp-relay
SERVERS="192.235.4.2"   # IP Aldarion
INTERFACES="eth1 eth2 eth3 eth4 eth5"
OPTIONS=""

service isc-dhcp-relay restart

#aldarion

apt update && apt install isc-dhcp-server -y
nano /etc/dhcp/dhcpd.conf

default-lease-time 600;
max-lease-time 7200;
authoritative;

# Subnet Keluarga Manusia (192.235.1.0/24)
subnet 192.235.1.0 netmask 255.255.255.0 {
    range 192.235.1.6 192.235.1.34;
    range 192.235.1.68 192.235.1.94;
    option routers 192.235.1.1;
    option domain-name-servers 192.168.122.1;
}

# Subnet Keluarga Peri (192.235.2.0/24)
subnet 192.235.2.0 netmask 255.255.255.0 {
    range 192.235.2.35 192.235.2.67;
    range 192.235.2.96 192.235.2.121;
    option routers 192.235.2.1;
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


nano /etc/default/isc-dhcp-server

INTERFACESv4="eth0"

service isc-dhcp-server restart

#testing
# durin (cek aktif)
ps aux | grep dhcrela

#tes dari Client
Client “Manusia” (di subnet 192.235.1.0/24)

apt update && apt install isc-dhcp-client -y
dhclient -v eth0
ip addr show eth0

Harus dapat IP antara .6–.34 atau .68–.94.

===========================================

Client “Peri” (di subnet 192.235.2.0/24)

apt update && apt install isc-dhcp-client -y
dhclient -v eth0
ip addr show eth0


Harus dapat IP antara .35–.67 atau .96–.121.

===========================================

#Khamul

Gunakan konfigurasi static di /etc/network/interfaces:

auto eth0
iface eth0 inet static
    address 192.235.3.95
    netmask 255.255.255.0
    gateway 192.235.3.1
    dns-nameservers 192.168.122.1

# Verifikasi dari Aldarion

#Cek lease yang aktif:

cat /var/lib/dhcp/dhcpd.leases



