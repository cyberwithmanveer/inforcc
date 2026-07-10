#!/usr/bin/perl

use if $^O eq "MSWin32", Win32::Console::ANSI;
use Getopt::Long;
use HTTP::Request;
use LWP::UserAgent;
use IO::Select;
use HTTP::Headers;
use IO::Socket;
use HTTP::Response;
use Term::ANSIColor;
use HTTP::Request::Common qw(POST);
use HTTP::Request::Common qw(GET);
use URI::URL;
use IO::Socket::INET;
use Data::Dumper;
use LWP::Simple;
use JSON qw( decode_json encode_json );

my $ua = LWP::UserAgent->new;
$ua = LWP::UserAgent->new(keep_alive => 1);
$ua->agent("Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.31 (KHTML, like Gecko) Chrome/26.0.1410.63 Safari/537.31");

GetOptions(
    "h|help" => \$help,
    "i|info=s" => \$site1,
    "n|number=s" => \$PhoneNumber,
    "mx|mailserver=s" => \$site2,
    "w|whois=s" => \$site3,
    "l|location=s" => \$site4,
    "c|cloudflare=s" => \$site5,
    "a|age=s" => \$site6,
    "ua|useragent=s" => \$useragent,
    "p|port=s" => \$target,
    "b|bin=s" => \$bin,
    "s|subdomain=s" => \$site8,
    "e|email=s" => \$email,
    "cms|cms=s" => \$site7,
);

if ($help) { banner();help(); }
if ($site1) { banner();Websiteinformation(); }
if ($PhoneNumber) { banner();Phonenumberinformation(); }
if ($site2) { banner();FindIPaddressandemailserver(); }
if ($site3) { banner();Domainwhoislookup(); }
if ($site4) { banner();Findwebsitelocation(); }
if ($site5) { banner();CloudFlare(); }
if ($site6) { banner();DomainAgeChecker(); }
if ($useragent) { banner();UserAgentInfo(); }
if ($target) { banner();port(); }
if ($bin) { banner();bin(); }
if ($site8) { banner();Subdomain(); }
if ($email) { banner();email(); }
if ($site7) { banner();cms(); }

if (!$help && !$site1 && !$PhoneNumber && !$site2 && !$site3 && !$site4 && !$site5 && !$site6 && !$useragent && !$target && !$bin && !$site8 && !$email && !$site7) {
    banner(); menu(); enter();
}

sub banner {
    system("clear"); system("cls") if $^O eq "MSWin32";
    print color('bold red'),"===============================================\n";
    print color('bold green'),"   ___        __                    ";
    print color('bold red'),"\n";
    print color('bold green'),"  |_ _| _ __ / _| ___  ___ _ __ ___  \n";
    print color('bold green'),"   | || '__| |_ / _ \/ __| '__/ _ \ \n";
    print color('bold green'),"   | || |  |  _|  __/ (__| | | (_) |\n";
    print color('bold green'),"  |___|_|  |_|  \___|\___|_|  \___/ \n";
    print color('bold red'),"===============================================\n";
    print color('bold yellow'),"  inforecc 🕵️ Information Gathering Tool 🔎\n";
    print color('bold red'),"===============================================\n";
    print color('bold white'),"  Author: cyberwithmanveer\n";
    print color('bold white'),"  GitHub: https://github.com/cyberwithmanveer/inforecc\n";
    print color('bold red'),"===============================================\n\n";
    print color('reset');
}

sub menu {
    print color('bold green'),"\t******************************************\n";
    print color('bold green'),"\t*        inforecc - INFO GATHERING       *\n";
    print color('bold green'),"\t******************************************\n";
    print color('bold yellow'),"\t[01] Website Information\n";
    print color('bold yellow'),"\t[02] Phone Number Information\n";
    print color('bold yellow'),"\t[03] Find IP Address And E-mail Server\n";
    print color('bold yellow'),"\t[04] Domain Whois Lookup\n";
    print color('bold yellow'),"\t[05] Find Website/IP Address Location\n";
    print color('bold yellow'),"\t[06] Bypass CloudFlare\n";
    print color('bold yellow'),"\t[07] Domain Age Checker\n";
    print color('bold yellow'),"\t[08] User Agent Info\n";
    print color('bold yellow'),"\t[09] Port Scanner\n";
    print color('bold yellow'),"\t[10] Credit Card Bin Checker\n";
    print color('bold yellow'),"\t[11] Subdomain Scanner\n";
    print color('bold yellow'),"\t[12] E-mail Address Checker\n";
    print color('bold yellow'),"\t[13] CMS Checker\n";
    print color('bold yellow'),"\t[14] Update\n";
    print color('bold yellow'),"\t[99] Exit\n";
    print color('bold green'),"\t******************************************\n\n";
    print color('bold red'),"\t[+] Select Number : ";
    chop(my $option = <STDIN>);
    print color('reset');

    if ($option eq "1")   { system("clear"); banner(); print "\t[+] Enter Website : "; chop($site1 = <STDIN>); Websiteinformation(); }
    if ($option eq "2")   { system("clear"); banner(); print "\t[+] Enter Phone Number : "; chop($PhoneNumber = <STDIN>); Phonenumberinformation(); }
    if ($option eq "3")   { system("clear"); banner(); print "\t[+] Enter Domain : "; chop($site2 = <STDIN>); FindIPaddressandemailserver(); }
    if ($option eq "4")   { system("clear"); banner(); print "\t[+] Enter Domain : "; chop($site3 = <STDIN>); Domainwhoislookup(); }
    if ($option eq "5")   { system("clear"); banner(); print "\t[+] Enter Website/IP : "; chop($site4 = <STDIN>); Findwebsitelocation(); }
    if ($option eq "6")   { system("clear"); banner(); print "\t[+] Enter Website : "; chop($site5 = <STDIN>); CloudFlare(); }
    if ($option eq "7")   { system("clear"); banner(); print "\t[+] Enter Domain : "; chop($site6 = <STDIN>); DomainAgeChecker(); }
    if ($option eq "8")   { system("clear"); banner(); UserAgentInfo(); }
    if ($option eq "9")   { system("clear"); banner(); port(); }
    if ($option eq "10")  { system("clear"); banner(); print "\t[+] Enter BIN : "; chop($bin = <STDIN>); bin(); }
    if ($option eq "11")  { system("clear"); banner(); print "\t[+] Enter Domain : "; chop($site8 = <STDIN>); Subdomain(); }
    if ($option eq "12")  { system("clear"); banner(); print "\t[+] Enter E-mail : "; chop($email = <STDIN>); email(); }
    if ($option eq "13")  { system("clear"); banner(); print "\t[+] Enter Website : "; chop($site7 = <STDIN>); cms(); }
    if ($option eq "14")  { system("clear"); banner(); update(); }
    if ($option eq "99")  { print color('bold red'),"\n[!] Exiting...\n"; print color('reset'); exit; }
}

sub help {
    print color('bold yellow'),"Usage: perl inforecc.pl [options]\n\n";
    print color('bold yellow'),"  -h, --help           Show this help message\n";
    print color('bold yellow'),"  -i, --info           Website Information\n";
    print color('bold yellow'),"  -n, --number         Phone Number Information\n";
    print color('bold yellow'),"  -mx, --mailserver    Find IP Address And E-mail Server\n";
    print color('bold yellow'),"  -w, --whois          Domain Whois Lookup\n";
    print color('bold yellow'),"  -l, --location       Find Website/IP Address Location\n";
    print color('bold yellow'),"  -c, --cloudflare     Bypass CloudFlare\n";
    print color('bold yellow'),"  -a, --age            Domain Age Checker\n";
    print color('bold yellow'),"  -ua, --useragent     User Agent Info\n";
    print color('bold yellow'),"  -p, --port           Port Scanner\n";
    print color('bold yellow'),"  -b, --bin            Credit Card BIN Checker\n";
    print color('bold yellow'),"  -s, --subdomain      Subdomain Scanner\n";
    print color('bold yellow'),"  -e, --email          E-mail Address Checker\n";
    print color('bold yellow'),"  -cms, --cms          CMS Checker\n";
    print color('reset');
    exit;
}

sub Websiteinformation {
    $url = "https://api.ip2country.info/ip?$site1";
    $request = $ua->get($url);
    $response = $request->content;
    if ($response =~ /"countryCode"/) {
        my $responseObject = decode_json($response);
        print "\n\t[+] Website: $site1\n";
        $host = $site1; $host =~ s/http:\/\///; $host =~ s/https:\/\///; $host =~ s/\/$//;
        $ip = (gethostbyname($host))[4];
        my ($a,$b,$c,$d) = unpack('C4',$ip);
        $ip_address ="$a.$b.$c.$d";
        print "\t[+] IP: $ip_address\n";
        printf "\t[+] Country Code: %s\n", $responseObject->{'countryCode'};
        printf "\t[+] Country Name: %s\n", $responseObject->{'countryName'};
    } else {
        print "\n\t[!] Cannot get info for $site1\n";
    }
}

sub Phonenumberinformation {
    $url = "http://apilayer.net/api/validate?access_key=6a2b604cd9c2bd7cb30c2da0f37a2399&number=$PhoneNumber";
    $request = $ua->get($url);
    $response = $request->content;
    if ($response =~ /"valid":true/) {
        my $responseObject = decode_json($response);
        print "\n";
        printf "\t[+] Number: %s\n", $responseObject->{'number'};
        printf "\t[+] Country: %s\n", $responseObject->{'country_name'};
        printf "\t[+] Location: %s\n", $responseObject->{'location'};
        printf "\t[+] Carrier: %s\n", $responseObject->{'carrier'};
        printf "\t[+] Line Type: %s\n", $responseObject->{'line_type'};
    } else {
        print "\n\t[!] Invalid phone number or API limit reached\n";
    }
}

sub FindIPaddressandemailserver {
    $url = "https://api.hackertarget.com/mx/?q=$site2";
    $request = $ua->get($url);
    $response = $request->content;
    print "\n\t[+] Domain: $site2\n";
    print "\t$response\n";
}

sub Domainwhoislookup {
    $url = "https://api.hackertarget.com/whois/?q=$site3";
    $request = $ua->get($url);
    $response = $request->content;
    print "\n\t[+] Domain: $site3\n";
    print "\t$response\n";
}

sub Findwebsitelocation {
    $host = $site4; $host =~ s/http:\/\///; $host =~ s/https:\/\///; $host =~ s/\/$//;
    $ip = (gethostbyname($host))[4];
    if ($ip) {
        my ($a,$b,$c,$d) = unpack('C4',$ip);
        $ip_address ="$a.$b.$c.$d";
        $url = "http://ip-api.com/json/$ip_address";
        $request = $ua->get($url);
        $response = $request->content;
        my $responseObject = decode_json($response);
        print "\n\t[+] IP: $ip_address\n";
        printf "\t[+] Country: %s\n", $responseObject->{'country'};
        printf "\t[+] Region: %s\n", $responseObject->{'regionName'};
        printf "\t[+] City: %s\n", $responseObject->{'city'};
        printf "\t[+] ISP: %s\n", $responseObject->{'isp'};
        printf "\t[+] Latitude: %s\n", $responseObject->{'lat'};
        printf "\t[+] Longitude: %s\n", $responseObject->{'lon'};
    } else {
        print "\n\t[!] Cannot resolve hostname\n";
    }
}

sub CloudFlare {
    $url = "https://api.hackertarget.com/reverseiplookup/?q=$site5";
    $request = $ua->get($url);
    $response = $request->content;
    print "\n\t[+] Website: $site5\n";
    print "\t$response\n";
}

sub DomainAgeChecker {
    $host = $site6; $host =~ s/http:\/\///; $host =~ s/https:\/\///; $host =~ s/\/$//;
    $url = "https://api.ip2country.info/ip?$host";
    $request = $ua->get($url);
    $response = $request->content;
    $ip = (gethostbyname($host))[4];
    if ($ip) {
        my ($a,$b,$c,$d) = unpack('C4',$ip);
        $ip_address ="$a.$b.$c.$d";
        print "\n\t[+] Domain: $site6\n";
        print "\t[+] IP: $ip_address\n";
        print "\t[+] Age check requires whois API\n";
    }
}

sub UserAgentInfo {
    $url = "http://www.useragentstring.com/";
    $request = $ua->get($url);
    print "\n\t[+] Your User Agent: " . $ua->agent() . "\n";
}

sub bin {
    $url = "https://lookup.binlist.net/$bin";
    $request = $ua->get($url);
    $response = $request->content;
    if ($response) {
        eval { my $responseObject = decode_json($response);
        print "\n\t[+] BIN: $bin\n";
        printf "\t[+] Scheme: %s\n", $responseObject->{'scheme'} // 'N/A';
        printf "\t[+] Type: %s\n", $responseObject->{'type'} // 'N/A';
        printf "\t[+] Brand: %s\n", $responseObject->{'brand'} // 'N/A';
        printf "\t[+] Country: %s\n", $responseObject->{'country'}->{'name'} // 'N/A';
        printf "\t[+] Bank: %s\n", $responseObject->{'bank'}->{'name'} // 'N/A';
        };
    } else {
        print "\n\t[!] Invalid BIN or API error\n";
    }
}

sub Subdomain {
    $ip = (gethostbyname($site8))[4];
    my ($a,$b,$c,$d) = unpack('C4',$ip);
    $ip_address ="$a.$b.$c.$d";
    $url = "https://api.hackertarget.com/hostsearch/?q=$site8";
    $request = $ua->get($url);
    $response = $request->content;
    print "\n\t[+] Website: $site8\n";
    print "\t[+] IP: $ip_address\n\n";
    print "\t$response\n";
}

sub port {
    print "\n\t[+] Enter Website/IP : ";
    chop($target = <STDIN>);
    $| = 1;
    print "\n\t[+] PORT\tSTATE\tSERVICE\n";
    print "\t" . "-" x 35 . "\n";
    my %ports = (
        21 => 'FTP', 22 => 'SSH', 23 => 'Telnet', 25 => 'SMTP',
        43 => 'Whois', 53 => 'DNS', 68 => 'DHCP', 80 => 'HTTP',
        110 => 'POP3', 115 => 'SFTP', 119 => 'NNTP', 123 => 'NTP',
        139 => 'NetBIOS', 143 => 'IMAP', 161 => 'SNMP', 220 => 'IMAP3',
        389 => 'LDAP', 443 => 'SSL', 1521 => 'Oracle SQL', 2049 => 'NFS',
        3306 => 'mySQL', 5800 => 'VNC', 8080 => 'HTTP'
    );
    foreach my $p (sort {$a<=>$b} keys(%ports)) {
        $socket = IO::Socket::INET->new(PeerAddr => $target, PeerPort => "$p", Proto => 'tcp', Timeout => 1);
        if ($socket) {
            printf "\t[+] %4s\tOpen\t%s\n", $p, $ports{$p};
        } else {
            printf "\t[+] %4s\tClosed\t%s\n", $p, $ports{$p};
        }
    }
}

sub email {
    $url = "https://api.2ip.me/email.txt?email=$email";
    $request = $ua->get($url);
    $response = $request->content;
    if ($response =~ /true/) {
        print "\n\t[+] E-mail: $email - Valid\n";
    } else {
        print "\n\t[+] E-mail: $email - Invalid\n";
    }
}

sub cms {
    $url = "https://whatcms.org/APIEndpoint?key=&url=$site7";
    $request = $ua->get($url);
    $response = $request->content;
    eval {
        my $responseObject = decode_json($response);
        print "\n\t[+] Website: $site7\n";
        if (exists $responseObject->{'result'}->{'name'}) {
            print "\t[+] CMS: " . $responseObject->{'result'}->{'name'} . "\n";
        }
        if (exists $responseObject->{'result'}->{'version'}) {
            print "\t[+] Version: " . $responseObject->{'result'}->{'version'} . "\n";
        }
    };
}

sub update {
    if ($^O =~ /MSWin32/) {
        print "\n\t[1] Download inforecc from GitHub\n";
        print "\t[2] Extract into Desktop\n";
        print "\t[3] cd Desktop/inforecc-master/\n";
        print "\t[4] perl inforecc.pl\n";
    } else {
        $linux = "/usr/share/inforecc";
        $termux = "/data/data/com.termux/files/usr/share/inforecc";
        if (-d $linux) {
            system("bash /usr/share/inforecc/update.sh");
        } elsif (-d $termux) {
            system("chmod +x /data/data/com.termux/files/usr/share/inforecc/update.sh && bash /data/data/com.termux/files/usr/share/inforecc/update.sh");
        }
    }
}

sub enter {
    print "\n\t[+] Press [ENTER] To Continue\n";
    local($|) = (1);
    my $resp = <STDIN>;
    banner(); menu();
}

sub item {
    my $n = shift // '+';
    return color('bold red')," [" , color('bold green'),"$n" , color('bold red'),"] " , color("bold white");
}
