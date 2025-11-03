# Erendis

apt update
apt install bind9 dnsutils -y
mkdir -p /etc/bind/zones
chown -R bind:bind /etc/bind/zones
nano /etc/bind/named.conf.local

# Isi
zone "k48.com" {
    type master;
    file "/etc/bind/zones/db.k48.com";
    allow-transfer { 192.235.3.4; };    # IP Amdir
    also-notify { 192.235.3.4; };
};

# Reverse zone untuk 192.235.4.0/24 (contoh subnet infra)
zone "4.235.192.in-addr.arpa" {
    type master;
    file "/etc/bind/zones/db.192.235.4";
    allow-transfer { 192.235.3.4; };
};

nano /etc/bind/zones/db.k48.com

# Ubah SOA jadi berikut
$TTL    604800
@       IN      SOA     ns1.k48.com. admin.k48.com. (
                              2025110101   ; Serial
                              3600         ; Refresh
                              1800         ; Retry
                              604800       ; Expire
                              86400 )      ; Minimum TTL

# dan tambahkan di akhir
Cincin-Sauron   IN TXT "elros.k48.com"
Aliansi-Terakhir IN TXT "pharazon.k48.com"

nano /etc/bind/zones/db.192.235.4

# Isi
$TTL    604800
@       IN      SOA     ns1.k48.com. admin.k48.com. (
                              2025110101 ; Serial
                              3600       ; Refresh
                              1800       ; Retry
                              604800     ; Expire
                              86400 )    ; Minimum TTL

; Nameserver
@       IN      NS      ns1.k48.com.
@       IN      NS      ns2.k48.com.

; PTR record (Reverse mapping)
3       IN      PTR     erendis.k48.com.
4       IN      PTR     amdir.k48.com.

# Periksa config (opsional)
named-checkconf
named-checkzone k48.com /etc/bind/zones/db.k48.com
named-checkzone 3.235.192.in-addr.arpa /etc/bind/zones/db.192.235.4

systemctl restart bind9
systemctl status bind9


# Amdir
apt update && apt install bind9 dnsutils -y
nano /etc/bind/named.conf.local

#isi
zone "k48.com" {
    type slave;
    masters { 192.235.3.3; };   # IP Erendis (master)
    file "/var/lib/bind/db.k48.com";
};

zone "4.235.192.in-addr.arpa" {
    type slave;
    masters { 192.235.3.3; };
    file "/var/lib/bind/db.192.235.4";
};

systemctl restart bind9
ls -l /var/lib/bind/

# Test di Erendis
dig @localhost k48.com
dig @localhost www.k48.com
dig txt cincin-sauron.k48.com
dig txt aliansi-terakhir.k48.com
dig -x 192.235.4.3
dig -x 192.235.4.4

# Test di Amdir
dig @localhost www.k48.com
dig @localhost -x 192.235.4.3
dig @localhost txt aliansi-terakhir.k48.com

# Test node lain
ping www.k48.com
dig www.k48.com
dig txt cincin-sauron.k48.com
