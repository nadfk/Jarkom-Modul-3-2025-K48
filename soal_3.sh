# Minastir

apt update && apt install bind9 -y && apt install systemctl -y
nano /etc/bind/named.conf.options

#isi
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

systemctl restart bind9
systemctl status bind9
dig google.com

# Ubah DNS beberapa node ke DNS Minastir (ex Anarion)
up echo nameserver 192.235.5.2 > /etc/resolv.conf

# Testing
# Node(ex anarion)
dig google.com