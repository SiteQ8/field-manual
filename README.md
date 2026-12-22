<!-- logo -->
<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="about/logo-dark.svg">
    <img src="about/logo.svg" height="84" alt="Field Manual">
  </picture>
</p>
<!-- /logo -->

# Field Manual

A command reference for blue and red teams, in two forms: a page you open in the browser and a menu you run in the terminal. Both work without a connection, and neither runs a command for you.

[![The first view of the page: the blue team sections on the left, the red team sections on the right](about/shot-en.webp)](https://siteq8.github.io/field-manual/)

## In the browser

Open [siteq8.github.io/field-manual](https://siteq8.github.io/field-manual/), or clone the repository and open `index.html`. The page holds 272 entries in 17 sections. Type the name of a tool, a port or an event number in the search box (Ctrl K takes you there), choose one team or both, and copy the command you need.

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
## The author and the book

<a href="https://cyberingulf.3li.info/"><img src="about/books-en.webp" width="360" align="right" alt="The two books standing side by side, the English textbook in front and the Arabic reference behind it"></a>

Field Manual is by [Ali AlEnezi](https://3li.info), a senior security architect in Kuwait who leads security architecture at one of the largest financial institutions in the country and chairs cybersecurity risk committees in the financial sector in Kuwait and the Arabian Gulf.

Its information is used to update his textbook, [Cybersecurity in the Gulf](https://cyberingulf.3li.info/). Commands change from one version to the next, as those of Volatility did in version 3, so any command the book mentions is looked up here before it goes to print. It adds:

- Firewall and audit policy commands for Windows and Linux (chapter 8, Network and Cloud Security, Residency and Sovereignty)
- The Windows event numbers that detection rules start from (chapter 19, Security Operations, Threat Intelligence and Incident Response)
- Triage, isolation and evidence commands for the first hour of an incident (chapter 19, Security Operations, Threat Intelligence and Incident Response)
- Both teams in one place, for exercises where defenders and testers work together (chapter 20, Offensive Security and Assurance)

The [About page](https://siteq8.github.io/field-manual/about/) shows where each of these lands in the book.

<br clear="both">

<div dir="rtl">

## عن الأداة والكتاب

<a href="https://gulfcyber.3li.info/"><img src="about/books-ar.webp" width="360" align="left" alt="الكتابان واقفان جنبا إلى جنب، المرجع العربي في الأمام والكتاب الإنجليزي خلفه"></a>

&rlm;Field Manual مرجع أوامر للفريقين الأزرق والأحمر، تبحث فيه باسم الأداة أو بجزء من الأمر وتنسخ ما تحتاج إليه، ويعمل من غير اتصال بالإنترنت.

الأداة من إعداد [علي العنزي](https://3li.info)، وهو مهندس وقيادي في أمن المعلومات يقود هندسة الأمن في إحدى كبرى المؤسسات المالية في الكويت، ويرأس لجانا لمخاطر الأمن السيبراني في القطاع المالي في الكويت والخليج العربي.

تستخدم معلومات الأداة في تحديث كتابه [«المرجع الخليجي الشامل في الأمن السيبراني»](https://gulfcyber.3li.info/).

تتغير صيغ الأوامر بين إصدار وآخر، كما تغيرت أوامر Volatility في إصدارها الثالث، فكل أمر يذكره الكتاب يراجع على هذا المرجع قبل الطباعة.

- أوامر جدار الحماية وسياسة التدقيق في ويندوز ولينكس (الفصل 8، أمن الأنظمة ونقاط النهاية)
- أرقام أحداث ويندوز التي تبدأ منها قواعد الكشف (الفصل 14، مراقبة الأمن والعمليات الأمنية)
- أوامر الفحص الأولي والعزل وجمع الأدلة في الساعة الأولى من الحادثة (الفصل 15، الاستجابة للحوادث والتحقيق الرقمي)
- أوامر الفريقين معا لمن يجهز تمرينا بين مهاجم ومدافع (الفصل 15، الاستجابة للحوادث والتحقيق الرقمي)

في [صفحة عن الأداة](https://siteq8.github.io/field-manual/about/ar/) موضع كل إضافة من فصول الكتاب.

<br clear="both">

</div>
<!-- /about -->

## License

MIT, see [LICENSE](LICENSE). The fonts of the page are Alexandria and IBM Plex Mono, both under the SIL Open Font License.
