This is mainly a back up, incase I need to reset what I have

The scripts are used to change the root password on the device.
After that do what you want

# Credits
* [**LowLevelProgramming**](https://youtu.be/KsiuA5gOl1o?si=7sBmWdhmyLVCmrGj)
* [**Easton's stuff**](https://geekness.eu/hacking-cheap-wifi-repeaters)



## Notes

**LuCi Page is available at prot 25000**

username: root
password: whaterver you changed it with

**Update opkg sources**

sources for model that I have.
```
src/gz reboot_core http://downloads.lede-project.org/releases/17.01.0/targets/ar71xx/generic/packages
src/gz reboot_base http://downloads.lede-project.org/releases/17.01.0/packages/mips_24kc/base
src/gz reboot_luci http://downloads.lede-project.org/releases/17.01.0/packages/mips_24kc/luci
src/gz reboot_packages http://downloads.lede-project.org/releases/17.01.0/packages/mips_24kc/packages
src/gz reboot_routing http://downloads.lede-project.org/releases/17.01.0/packages/mips_24kc/routing
src/gz reboot_telephony http://downloads.lede-project.org/releases/17.01.0/packages/mips_24kc/telephony

```



**Disable DNS hijacking**



add this to the local startup on luci

```

devconfig=`uci -q get system.@system[0].isconfig`	

if [ "$devconfig" != "1" ]; then

uci set system.@system[0].isconfig='1'
uci commit system
reboot

fi



```



or ssh then do
```

uci set system.@system[0].isconfig='1'
uci commit system

```



**Disabling cummuos and lighttpd**

Should be safe to disable these



**Warning:**

Disabling MasterCtrl will disable the reset button

**Seting up as wireless bridge**

1. After updating sources, install relayd and luci-proto-relay
2. Make new interface, set protocol to relay bridge
3. Relay the downstream with the upstream
4. Disable DHCP for the donwstream interface, including ipv6



