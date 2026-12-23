# <img src="about/mark.svg" width="36" height="36" alt="" align="center"> Field Manual

<!-- film -->
![Ten seconds of Field Manual: a search for connections finds the Linux command that lists them, then a search for isolation finds its lines and copies them](about/flow.gif)

The command you need in the middle of the job, and it works offline.

**[Open it](https://siteq8.github.io/field-manual/)** | [How it works](https://siteq8.github.io/field-manual/about/) | [بالعربية](#بالعربية)
<!-- /film -->

It is for blue and red teams, and it comes in two forms: a page for the browser and a menu for the terminal. Neither of them runs a command for you.

## In the browser

The whole manual is in `index.html`, 272 entries in 17 sections, so a copy of it on your laptop is all you need where there is no network. Type the name of a tool, a port or an event number in the search box (Ctrl K takes you there), choose one team or both, and copy the command you need.

## In the terminal

It needs Bash 4 or later and `dialog`.

```bash
sudo apt install dialog
git clone https://github.com/SiteQ8/field-manual.git
cd field-manual
bash field-manual.sh
```

To have it as a command of its own, install it for your user:

```bash
./install.sh
field-manual
```

The installer copies the files to `~/.local/share/field-manual` and puts `field-manual` in `~/.local/bin`. If `dialog` is missing it installs it with the package manager of the system, which may ask for your password. `./install.sh uninstall` removes both.

Move with the arrow keys or the number beside an item, open it with Enter and go back with Esc. When you close a page it offers to copy it, if `xclip`, `xsel` or `pbcopy` is installed. The search looks through 389 commands from both teams.

You can also search the files directly:

```bash
grep -ri 'sqlmap' modules/
```

`bash tests/menus.sh` opens every item of the menus and checks that its page comes up. It needs neither `dialog` nor a screen. `sudo python3 tests/isolation.py` runs the Linux isolation commands in a small network of its own, line by line, and checks that your own session lives through all of them and nobody else’s does.

## What it holds

| Blue team | In it |
|---|---|
| Preparation | Key documents, NIST Cybersecurity Framework functions, response phases, audit policy |
| Identify | Nmap, OpenVAS, Windows and Linux discovery, Active Directory, file hashes |
| Protect | iptables, UFW, Windows Firewall, registry hardening, a honey port |
| Detect | tcpdump, TShark, Snort, certificate checks, Windows and Linux logs, auditd |
| Respond | Triage on Windows and Linux, isolation, evidence, Volatility, first look at malware |
| Recover | System files, boot repair, packages, file systems, accounts |
| Forensics | Disk images, timelines, file carving, packet captures, logs |
| Windows event IDs | Logons and logon types, accounts, processes, Kerberos, policy, PowerShell, shares |

| Red team | In it |
|---|---|
| OSINT and recon | WHOIS, DNS, certificate logs, subdomains, Google, Shodan |
| Windows | Host and account information, passwords, persistence, remote execution |
| Linux | Host information, sudo and SUID, persistence, port forwarding |
| Ports and protocols | Common TCP ports, SCADA and ICS, subnets, IPv6, TTL |
| Exploitation | Metasploit, msfvenom, sqlmap, web tools, Hydra, Hashcat |
| Credentials | Mimikatz, LSASS, pass the hash, Kerberoasting, AS-REP roasting |
| Tunneling and pivoting | SSH, ProxyChains, Chisel, Ligolo-ng, socat, sshuttle |
| Reverse shells | Listeners, shells by language, TTY upgrade, file transfer |
| Scripting | PowerShell, batch, Python, Bash, Scapy |

The terminal version adds pages the browser does not have: Nessus, AppLocker and IPsec, everyday Windows and Linux commands, macOS, healthcare ports, post-exploitation, and a short sheet for quick reference.

## Before you use it

Field Manual is for learning, and for systems you own or have written permission to test. Testing a system without permission is a crime in Kuwait and across the Gulf, whatever the intention.

Names in angle brackets, such as `<IP>`, are for you to fill in. Options change between versions of a tool, so check a command against its own manual before you rely on it.

## Sources

The commands come from two books, "Blue Team Field Manual (BTFM)" by Alan White and Ben Clark and "Red Team Field Manual v2 (RTFM)" by Ben Clark and Nick Downer. Their authors keep all rights in their works. See [NOTICE.md](NOTICE.md).

<!-- about -->
## In my textbook

<a href="https://cyberingulf.3li.info/"><img src="about/books-en.webp" width="280" align="right" alt="The two books standing side by side, the English textbook in front and the Arabic reference behind it"></a>

The first hour of an incident, from the first questions to the isolation and the evidence, is in my textbook, [Cybersecurity in the Gulf](https://cyberingulf.3li.info/), as well. Commands change from one version to the next, as those of Volatility did, so any command the book mentions is looked up here before it goes to print.

Field Manual is the work of [Ali AlEnezi](https://3li.info), a senior security architect in Kuwait. [My other tools](https://github.3li.info/)

<br clear="both">

<div dir="rtl">

## بالعربية

<!-- film-ar -->
دليل أوامر ترجع إليه وقت العمل، ويعمل بلا إنترنت.

**[افتحها](https://siteq8.github.io/field-manual/)** | [شرحها](https://siteq8.github.io/field-manual/about/ar/)
<!-- /film-ar -->

<a href="https://gulfcyber.3li.info/"><img src="about/books-ar.webp" width="280" align="left" alt="الكتابان واقفان جنبا إلى جنب، المرجع العربي في الأمام والكتاب الإنجليزي خلفه"></a>

الأسئلة الأولى والعزل وجمع الدليل في الساعة الأولى من الحادثة جزء من كتابي [«المرجع الخليجي الشامل في الأمن السيبراني»](https://gulfcyber.3li.info/)، وكل أمر يذكره الكتاب يراجع هنا قبل الطباعة، لأن صيغ الأوامر تتغير من إصدار إلى آخر كما حدث في Volatility.

&rlm;Field Manual من عمل [علي العنزي](https://3li.info)، وهو مهندس وقيادي في أمن المعلومات في الكويت، و[هذه بقية أدواتي](https://github.3li.info/ar/).

<br clear="both">

</div>
<!-- /about -->

## License

MIT, see [LICENSE](LICENSE). The fonts are IBM Plex Sans Condensed, IBM Plex Sans Arabic and IBM Plex Mono, all under the SIL Open Font License.
