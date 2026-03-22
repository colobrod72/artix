#!/bin/bash
rc-service ntpd start
s6-rc -u change openntpd
basestrap /mnt base base-devel s6-base elogind-s6
basestrap /mnt linux linux-firmware linux-headers
fstabgen -U /mnt >> /mnt/etc/fstab
artix-chroot /mn
tln -sf /usr/share/zoneinfo/Asia/Novosibirsk /etc/localtime
hwclock --systohc
pacman -S nano
nano /etc/locale.gen
locale-gen
pacman -S grub os-prober efibootmgr                                                   
grub-install --target=x86_64-efi --efi-directory=/boot/efi --bootloader-id=grub
grub-mkconfig -o /boot/grub/grub.cfg
useradd -m zx
pacman -S connman-s6 connman-gtk
touch /etc/s6/adminsv/default/contents.d/connmand
s6-db-reload
