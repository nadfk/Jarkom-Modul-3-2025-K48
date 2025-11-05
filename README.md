# Laporan Resmi Praktikum Jarkom Modul 3

| Nama Anggota | NRP |
|--------------|-----|
|Khumaidi Kharis A. | 5027241049|
|Nadia Fauziazahra K. | 5027241094|

## Nomor 1

Pada soal ini, kita perlu setting konfigurasi di setiap node pada topologi. Hal ini bertujuan agar semua node bisa saling komunikasi dan connect ke internet

Durin

```bash
auto eth0
iface eth0 inet dhcp   

auto eth1
iface eth1 inet static
  address 192.235.1.1
  netmask 255.255.255.0

auto eth2
iface eth2 inet static
  address 192.235.2.1
  netmask 255.255.255.0

auto eth3
iface eth3 inet static
  address 192.235.3.1
  netmask 255.255.255.0

auto eth4
iface eth4 inet static
  address 192.235.4.1
  netmask 255.255.255.0

auto eth5
iface eth5 inet static
  address 192.235.5.1
  netmask 255.255.255.0

up sysctl -w net.ipv4.ip_forward=1
up apt update && apt install iptables -y
up iptables -t nat -A POSTROUTING -o eth0 -j MASQUERADE -s 192.235.0.0/16
```

Elendil

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.1.2
    	netmask 255.255.255.0
    	gateway 192.235.1.1
up echo nameserver 192.168.122.1 > /etc/resolv.conf
```

Isildul

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.1.3
    	netmask 255.255.255.0
    	gateway 192.235.1.1
up echo nameserver 192.168.122.1 > /etc/resolv.conf
```

Anarion

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.1.4
    	netmask 255.255.255.0
    	gateway 192.235.1.1
up echo nameserver 192.168.122.1 > /etc/resolv.conf
```

Miriel

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.1.5
    	netmask 255.255.255.0
    	gateway 192.235.1.1
up echo nameserver 192.168.122.1 > /etc/resolv.conf
```

Amandil

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.1.6
    	netmask 255.255.255.0
    	gateway 192.235.1.1
up echo nameserver 192.168.122.1 > /etc/resolv.conf
```

Elros

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.1.7
    	netmask 255.255.255.0
    	gateway 192.235.1.1
up echo nameserver 192.168.122.1 > /etc/resolv.conf
```

Gilgalad

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.2.2
    	netmask 255.255.255.0
    	gateway 192.235.2.1
up echo nameserver 192.168.122.1 > /etc/resolv.conf
```

Celebrimbor

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.2.3
    	netmask 255.255.255.0
    	gateway 192.235.2.1
up echo nameserver 192.168.122.1 > /etc/resolv.conf
```

Pharazon

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.2.4
    	netmask 255.255.255.0
    	gateway 192.235.2.1
up echo nameserver 192.168.122.1 > /etc/resolv.conf
```

Galadriel

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.2.5
    	netmask 255.255.255.0
    	gateway 192.235.2.1
up echo nameserver 192.168.122.1 > /etc/resolv.conf
```

Celeborn

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.2.6
    	netmask 255.255.255.0
    	gateway 192.235.2.1
up echo nameserver 192.168.122.1 > /etc/resolv.conf
```

Oropher

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.2.7
    	netmask 255.255.255.0
    	gateway 192.235.2.1
up echo nameserver 192.168.122.1 > /etc/resolv.conf
```

Khamul

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.3.2
    	netmask 255.255.255.0
    	gateway 192.235.3.1
up echo nameserver 192.168.122.1 >> /etc/resolv.conf
```

Erendis 

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.3.3
    	netmask 255.255.255.0
    	gateway 192.235.3.1
up echo nameserver 192.168.122.1 >> /etc/resolv.conf
```

Amdir

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.3.4
    	netmask 255.255.255.0
    	gateway 192.235.3.1
up echo nameserver 192.168.122.1 >> /etc/resolv.conf
```

Aldarion

```bash
auto eth0
iface eth0 inet static
    address 192.235.4.2
    netmask 255.255.255.0
    gateway 192.235.4.1
up echo nameserver 192.168.122.1 >> /etc/resolv.conf
```

Palantir

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.4.3
    	netmask 255.255.255.0
    	gateway 192.235.4.1
up echo nameserver 192.168.122.1 >> /etc/resolv.conf
```

Narvi

```bash
auto eth0
    iface eth0 inet static
    	address 192.235.4.4
    	netmask 255.255.255.0
    	gateway 192.235.4.1
up echo nameserver 192.168.122.1 >> /etc/resolv.conf
```

Minastir

```bash
auto eth0
    iface eth0 inet static
        address 192.235.5.2
        netmask 255.255.255.0
        gateway 192.235.5.1
up echo nameserver 192.168.122.1 > /etc/resolv.conf
```

![](src/1.1.png)
---
![](src/1.2.png)

## Nomor 2

Pada soal ini, kita diminta untuk mengonfigurasi `Aldarion` (DHCP Server) agar dapat mengalokasikan alamat IP secara otomatis kepada klien di berbagai subnet, dan memastikan `Durin` (Router) dapat memfasilitasi komunikasi tersebut. Ini mereplikasi mekanisme penetapan alamat IP dinamis yang dikendalikan secara terpusat.

***Walkthrough***

Durin

```bash
apt update && apt install isc-dhcp-relay -y
nano /etc/default/isc-dhcp-relay
```

Isi konfigurasi seperti berikut

```bash
SERVERS="192.235.4.2"   # IP Aldarion
INTERFACES="eth1 eth2 eth3 eth4 eth5"
OPTIONS=""
```

Setelah save perubahan, restart DHCP relay

```bash
service isc-dhcp-relay restart
```

Aldarion

```bash
apt update && apt install isc-dhcp-server -y
nano /etc/dhcp/dhcpd.conf
```

Isi berikut

```bash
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
```

```bash
nano /etc/default/isc-dhcp-server
```

Isi berikut

```bash
INTERFACESv4="eth0"
```
Setelah save perubahan, restart DHCP

```bash
service isc-dhcp-server restart
```

***Testing***

Cek running program di Durin

```bash
ps aux | grep dhcrela
```

Cek di subnet manusia(192.235.1.0/24)

```bash
apt update && apt install isc-dhcp-client -y
dhclient -v eth0
ip addr show eth0
```

Setelah cek IP dari DHCP, pastikan ip berada pada range yang telah ditentukan

Cek di subnet Peri(192.235.2.0/24)

```bash
apt update && apt install isc-dhcp-client -y
dhclient -v eth0
ip addr show eth0
```

Setelah cek IP dari DHCP, pastikan ip berada pada range yang telah ditentukan

Cek di Khamul

Gunakan konfigurasi stati di interface

```bash
nano /etc/network/interfaces
```

Isi file dengan configurasi berikut

```bash
auto eth0
iface eth0 inet static
    address 192.235.3.95
    netmask 255.255.255.0
    gateway 192.235.3.1
    dns-nameservers 192.168.122.1
```

Setelah itu, verifikasi di node `Aldarion` untuk cek semua lease yang aktif

```bash
cat /var/lib/dhcp/dhcpd.leases
```

![](src/2.1.png)
---
![](src/2.2.png)
---
![](src/2.3.png)

## Nomor 3

Pada soal ini, kita diminta untuk mengonfigurasi `Minastir` sebagai menara pengawas, yang secara teknis berfungsi ganda, yakni sebagai DNS Forwarder untuk mengontrol resolusi nama eksternal dan sebagai titik kontrol akses (Firewall/NAT) untuk lalu lintas ke internet. Tujuannya adalah memastikan sentralisasi dan pengawasan terhadap semua komunikasi eksternal.

***Walkthrough***

[Durin]

```bash
apt update && apt install bind9 -y 
apt install systemctl -y
nano /etc/bind/named.conf.options
```

Isi dengan konfigurasi berikut

```bash
options {
    directory "/var/cache/bind";

    // DNS luar sebagai forwarder (Valinor)
    forwarders {
        192.168.122.1;    // DNS host (Valinor)
    };

    allow-query { any; }; // semua boleh minta query
    allow-recursion { any; };
    dnssec-validation no;

    listen-on { any; };
    listen-on-v6 { none; };
};
```

***Testing***

Setelah save perubahan, restart DHCP dan test dig ke google

```bash
systemctl restart bind9
systemctl status bind9
dig google.com
```

Untuk bisa connect ke gateway `Minastir`, konfigurasi nameserver pada node perlu diubah menjadi tertuju ke IP `Minastir`.

```bash
up echo nameserver 192.235.5.2 > /etc/resolv.conf
```

Selanjutnya, testing di node lain(ex `Anarion`)

```bash
dig google.com
```

Pastikan server tertuju ke IP  `Minastir`

![](src/3.1.png)
---
![](src/3.2.png)

## Nomor 4

Pada soal ini, kita diminta untuk mengimplementasikan layanan resolusi nama terpusat yang handal menggunakan dua server, yakni `Erendis` (DNS Master) dan `Amdir` (DNS Slave). Tujuannya adalah menciptakan sebuah Zona Otoritatif untuk domain k48.com dan memastikan Redundansi layanan penamaan.

***Walkthrough***

[Erendis]

```bash
apt update && apt install bind9 -y
apt install systemctl -y
systemctl start bind9
nano /etc/bind/named.conf.local
```

Isi dengan konfigurasi berikut

```bash
zone "k48.com" {
    type master;
    file "/etc/bind/zones/db.k48.com";
    allow-transfer { 192.235.3.4; };  // IP Amdir
};
```

Selanjutnya, membuat directori zones yang nantinya terdapat file konfigurasi k48.com

```bash
mkdir -p /etc/bind/zones
nano /etc/bind/zones/db.k48.com
```

Isi sesuai berikut

```bash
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
```

Setelah save, restart bind9

```bash
systemctl restart bind9
```

[Amdir]

```bash
apt update && apt install bind9 -y
apt install systemctl -y
systemctl start bind9

nano /etc/bind/named.conf.local
```

Isi konfigurasi seperti berikut

```bash
zone "k48.com" {
    type slave;
    masters { 192.235.3.3; }; // IP Erendis
    file "/var/lib/bind/db.k48.com";
};
```

Selanjutnya, restrat bind9

```bash
systemctl restart bind9
```

***Testing***

Cek untuk memastikan file ada

```bash
ls /var/lib/bind/
```

Selanjutnya, kita perlu melakukan testing di node lain(ex `Elros`)

```bash
dig @192.235.3.3 elros.k48.com
dig @192.235.3.4 elros.k48.com
dig @192.235.3.3 www.k48.com
```

![](src/4.1.png)
---
![](src/4.2.png)
---
![](src/4.3.png)

## Nomor 5

Soal ini melanjutkan konfigurasi layanan DNS yang dipimpin oleh `Erendis`, dengan fokus pada penambahan record spesifik untuk meningkatkan aksesibilitas dan kemudahan pelacakan jaringan. Tujuannya adalah membuat struktur penamaan menjadi lebih fleksibel dan transparan.

***Walkthrough***

[Erendis]

```bash
apt update && apt install bind9 dnsutils -y
```

Selanjutnya membuat directory zones yang nantinya membuat file config local untuk zona yang dibuat

```bash
mkdir -p /etc/bind/zones
chown -R bind:bind /etc/bind/zones
nano /etc/bind/named.conf.local
```

Tambahkan(overwrite) konfigurasi berikut ke file _named.conf.local_ yang sudah dibuat

```bash
# Reverse zone untuk 192.235.4.0/24 (contoh subnet infra)
zone "4.235.192.in-addr.arpa" {
    type master;
    file "/etc/bind/zones/db.192.235.4";
    allow-transfer { 192.235.3.4; };
};
```

Selanjutnya, perlu menambahkan untuk TXT Record dan edit SOA pada file db.k48.com

```bash
nano /etc/bind/zones/db.k48.com
```

Ubah SOA menjadi berikut

```bash
$TTL    604800
@       IN      SOA     ns1.k48.com. admin.k48.com. (
                              2025110101   ; Serial
                              3600         ; Refresh
                              1800         ; Retry
                              604800       ; Expire
                              86400 )      ; Minimum TTL
```

Selanjutnya tambahkan konfigurasi untuk TXT Record

```bash
Cincin-Sauron   IN TXT "elros.k48.com"
Aliansi-Terakhir IN TXT "pharazon.k48.com"
```

Selanjutnya edit untuk konfigurasi reverse PTR

```bash
nano /etc/bind/zones/db.192.235.4
```

Tambahkan konfigurasi berikut

```bash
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
```

Terakhir, restart bind9

```bash
systemctl restart bind9
systemctl status bind9
```

[Amdir]

Edit file named.conf.local untuk menambahkan konfigurasi reverse PTR

```bash
apt update && apt install bind9 dnsutils -y
nano /etc/bind/named.conf.local
```

Tambahkan untuk konfigurasi berikut

```bash
zone "4.235.192.in-addr.arpa" {
    type slave;
    masters { 192.235.3.3; };
    file "/var/lib/bind/db.192.235.4";
};
```

Terakhir restart bind9 dan cek file

```bash
systemctl restart bind9
ls -l /var/lib/bind/
```

***Testing***

[Erendis dan Amdir]

```bash
dig @localhost k48.com
dig @localhost www.k48.com
dig @localhost txt aliansi-terakhir.k48.com
dig @localhost txt cincin-sauron.k48.com
```

![](src/5.1.png)
---
![](src/5.2.png)

## Nomor 6

Pada soal ini, kita diminta untuk menyesuaikan kebijakan alokasi alamat IP di `Aldarion` (DHCP Server) terkait durasi peminjaman bagi klien dinamis yang berbeda. Ini adalah langkah untuk mengoptimalkan penggunaan pool IP berdasarkan kebutuhan dan stabilitas koneksi dari masing-masing kelompok klien.

***Walkthrough***

Pertama kita perlu menambahkan configurasi untuk lease time di file dhcpd.conf di `Aldarion`

[Aldarion]

```bash
nano /etc/dhcp/dhcpd.conf
```

Overwrite konfigurasi berikut

```bash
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
```

Setelah save, restart DHCP

```bash
service isc-dhcp-server restart
```

***Testing***

[Salah satu node setiap keluarga manusia dan peri]

```bash
apt update && apt install isc-dhcp-client -y
dhclient -r eth0  
dhclient -v eth0  
```

Cek untuk hasil IP yang didapatkan, pastikan sesuai dengan range yang telah ditentukan tiap subnet keluarga

```bash
ip addr show eth0
```

Cek untuk detail lease time 

```bash
cat /var/lib/dhcp/dhclient.leases
```

![](src/6.1.png)
---
![](src/6.2.png)