#!/bin/bash 

#1
#preparing enviroment
road="~/exam_results/audit/"
mkdir -p "$raod"
touch "$raod/notes.txt"
pwd > "$road/cwd.txt"

cd "$road"
#2
#users analyse
cat /etc/passwd > users.txt
grep "/bin/bash" /etc/passwd > bash_users.txt
sed "s|/bin/bash|/usr/bin/zsh|g" /etc/passwd | head -n 5 > shell_preview.txt

#3
#system info
uname > sysinfo.txt
arch >> sysinfo.txt
head -n 3 /etc/group > group_summary.txt
tail -n 2 /etc/group >> group_summary.txt

#4
#finding  configuration and log file
find /etc -type f -name "*.conf" > conf_files.txt
ls -lhS /var/log | head -n 10 > top_logs.txt 

#5
#managing accesses
cp /etc/hosts /home/naser/exam_results/audit
mv hosts hosts.bak
chmod 600 hosts.bak
ls -l hosts.bak > hosts_perm.txt 

#6
#removing
find audit -type f -name "*.txt" ! -name "hosts_perm.txt" ! -name "notes.txt" -delete
