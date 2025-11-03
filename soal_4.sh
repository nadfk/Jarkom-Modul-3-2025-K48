# Erendis
apt update && apt install bind9 -y
apt install systemctl -y
systemctl start bind9
nano /etc/bind/named.conf.local

#isi
zone "k48.com" {
    type master;
    file "/etc/bind/zones/db.k48.com";
    allow-transfer { 192.235.3.4; };  // IP Amdir
};

mkdir -p /etc/bind/zones
nano /etc/bind/zones/db.k48.com

# Isi 
$TTL    604800
@       IN      SOA     ns1.k48.com. root.k48.com. (
                              2         ; Serial
                         604800         ; Refresh
                          86400         ; Retry
                        2419200         ; Expire
                         604800 )       ; Negative Cache TTL

; Nameserver
@       IN      NS      ns1.k48.com.
@       IN      NS      ns2.k48.com.

; Hostname mapping
ns1     IN      A       192.235.3.3     ; Erendis
ns2     IN      A       192.235.3.4     ; Amdir

; Important nodes (A Record)
palantir    IN  A   192.235.4.2
elros       IN  A   192.235.1.2
pharazon    IN  A   192.235.2.2
elendil     IN  A   192.235.1.3
isildur     IN  A   192.235.1.4
anarion     IN  A   192.235.1.5
galadriel   IN  A   192.235.2.3
celeborn    IN  A   192.235.2.4
oropher     IN  A   192.235.2.5

; Alias utama (CNAME)
www     IN  CNAME   palantir.k48.com.

systemctl restart bind9

# Amdir
apt update && apt install bind9 -y
apt install systemctl -y
systemctl start bind9

nano /etc/bind/named.conf.local

# Isi
zone "k48.com" {
    type slave;
    masters { 192.235.3.3; }; // IP Erendis
    file "/var/lib/bind/db.k48.com";
};

systemctl restart bind9

# cek file
ls /var/lib/bind/

# Testing dari node lain(ex Elros)
dig @192.235.3.3 elros.k48.com
dig @192.235.3.4 elros.k48.com
dig @192.235.3.3 www.k48.com
