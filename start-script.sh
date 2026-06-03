#!/bin/bash

set -e
exec > /var/log/cloud-init-output.log 2>&1

apt update


adduser --disabled-password --gecos "" <user>
usermod -aG sudo <user>

echo "<user> ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/<user>
chmod 440 /etc/sudoers.d/<user>
visudo -cf /etc/sudoers.d/<user>

mkdir -p /home/<user>/.ssh
cp /root/.ssh/authorized_keys /home/<user>/.ssh/authorized_keys

chmod 700 /home/<user>/.ssh
chmod 600 /home/<user>/.ssh/authorized_keys
chown -R <user>:<user> /home/<user>/.ssh

sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config
sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication no/' /etc/ssh/sshd_config

/usr/sbin/sshd -t
systemctl restart ssh
