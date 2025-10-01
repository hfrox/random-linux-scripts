#/bin/bash

# Check if script is being ran as admin
if ! [ $(id -u) = 0 ]; then
   echo "Please run script with sudo"
   exit 1
fi
#Note the -y at the end of most commands means autoanswer yes on commands that normally need you to press y on

#installs the add-apt-repository command needed to add another app repository
apt install software-properties-common -y
#adds the dotnet backports repository needed to install dotnetruntime7
add-apt-repository ppa:dotnet/backports -y
#install dotnet8 needed for vintage story 1.21 and dotnet7 needed for pre 1.21
apt install dotnet-runtime-8.0 dotnet-runtime-7.0 -y
#install alot of sound shit that isn't documented and cause me a fucking headache
apt install libasound2t64 libopenal1 libopenal-dev -y
#download the launcher installer
wget "https://github.com/XurxoMF/vs-launcher/releases/download/1.5.8/vs-launcher-1.5.8.deb"
#install the launcher
apt install "./vs-launcher-1.5.8.deb" -y
#delete the installer
rm ./vs-launcher-1.5.8.deb
