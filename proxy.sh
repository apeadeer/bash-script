#!/bin/bash

proxyip="http://172.18.224.1:7897"

if [ "$1" = "on" ]; then
	export http_proxy="$proxyip"
	export https_proxy="$proxyip"
	echo "已打开 $proxyip"
elif [ "$1" = "off" ]; then
	unset http_proxy
        unset https_proxy
	echo "已关闭 $proxyip"
elif [ "$1" = "status" ] ;then
	echo "http=$http_proxy"
	echo "https=$https_proxy"
else 
	echo "How to use: $0 {on|off|status}"
	exit 1
fi
