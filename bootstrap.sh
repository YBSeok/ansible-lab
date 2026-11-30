#! /usr/bin/env bash

# CentOS 7 EOL Repository Fix
sed -i 's/^mirrorlist=/#mirrorlist=/g' /etc/yum.repos.d/CentOS-Base.repo
sed -i 's|^#baseurl=http://mirror.centos.org/centos/$releasever|baseurl=https://vault.centos.org/7.9.2009|g' /etc/yum.repos.d/CentOS-Base.repo


yum install epel-release -y
yum install ansible -y