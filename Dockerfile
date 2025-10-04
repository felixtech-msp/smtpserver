FROM debian:bookworm-slim
RUN apt-get update && apt-get install postfix mailutils dnsutils -y && apt autoclean
RUN postconf -e 'maillog_file = /dev/stdout' && \
    postconf -e 'myhostname = mailrelay.example.com' && \
    postconf -e 'mydomain = example.com' && \
    postconf -e 'relay_domains = example.com' && \
    postconf -e 'myorigin = /etc/mailname' && \
    postconf -e 'mydestinatcomn = mailrelay.example.com, mailrelay, localhost.localdomain, localhost' && \
    postconf -e 'mynetworks = 127.0.0.0/8 [::ffff:127.0.0.0]/104 [::1]/128 172.16.0.0/16 10.0.0.0/16' && \
    postconf -e 'inet_protocols = ipv4' && \
    postconf -e 'smtp_host_lookup = dns' && \
    postconf -e 'smtp_tls_ciphers = high' && \
    postconf -e 'smtpd_tls_ciphers = high' && \
    postconf -e 'smtpd_tls_mandatory_protocols = !SSLv2, !SSLv3, !TLSv1, !TLSv1.1' && \
    postconf -e 'smtpd_tls_protocols = !SSLv2, !SSLv3, !TLSv1, !TLSv1.1' && \
    postconf -e 'smtp_tls_mandatory_protocols = !SSLv2, !SSLv3, !TLSv1, !TLSv1.1' && \
    postconf -e 'smtp_tls_protocols = !SSLv2, !SSLv3, !TLSv1, !TLSv1.1' && \
    postconf -e 'smtp_tls_exclude_ciphers = EXP, MEDIUM, LOW, DES, 3DES, SSLv2' && \
    postconf -e 'smtpd_tls_exclude_ciphers = EXP, MEDIUM, LOW, DES, 3DES, SSLv2' && \
    postconf -e 'tls_high_cipherlist = kEECDH:+kEECDH+SHA:kEDH:+kEDH+SHA:+kEDH+CAMELLIA:kECDH:+kECDH+SHA:kRSA:+kRSA+SHA:+kRSA+CAMELLIA:!aNULL:!eNULL:!SSLv2:!RC4:!MD5:!DES:!EXP:!SEED:!IDEA:!3DES' && \
    postconf -e 'tls_medium_cipherlist = kEECDH:+kEECDH+SHA:kEDH:+kEDH+SHA:+kEDH+CAMELLIA:kECDH:+kECDH+SHA:kRSA:+kRSA+SHA:+kRSA+CAMELLIA:!aNULL:!eNULL:!SSLv2:!MD5:!DES:!EXP:!SEED:!IDEA:!3DES' && \
    echo "mailrelay.example.com" > /etc/mailname
VOLUME /var/spool/postfix
ENTRYPOINT ["/usr/sbin/postfix", "start-fg"]
