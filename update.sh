#!/bin/bash

red="\e[0;31m"
green="\e[0;32m"
off="\e[0m"

function banner() {
clear
echo "  ___        __                    ";
echo " |_ _| _ __ / _| ___  ___ _ __ ___ ";
echo "  | || '__| |_ / _ \/ __| '__/ _ \ ";
echo "  | || |  |  _|  __/ (__| | | (_) |";
echo " |___|_|  |_|  \___|\___|_|  \___/ ";
echo "                                    ";
echo "  inforecc - Information Gathering Tool  ";
}

function termux() {
  echo -e "$red [$green+$red]$off Cleaning Up Old Directories ...";
  rm -r "/data/data/com.termux/files/usr/share/inforecc"
  echo -e "$red [$green+$red]$off Installing ...";
  git clone https://github.com/cyberwithmanveer/inforecc "/data/data/com.termux/files/usr/share/inforecc";
  rm -r "/data/data/com.termux/files/usr/share/inforecc/config"

  if [ -d "/data/data/com.termux/files/usr/share/inforecc" ]; then
    echo -e "$red [$green+$red]$off Tool Successfully Updated! Type: inforecc"
    sleep 5;
    inforecc
  else
    echo -e "$red [$green✘$red]$off Update failed!";
    exit
  fi
}

function linux() {
  echo -e "$red [$green+$red]$off Cleaning Up Old Directories ...";
  sudo rm -r "/usr/share/inforecc"
  echo -e "$red [$green+$red]$off Installing ...";
  sudo git clone https://github.com/cyberwithmanveer/inforecc "/usr/share/inforecc";
  sudo rm -r "/usr/share/inforecc/config"

  if [ -d "/usr/share/inforecc" ]; then
    echo -e "$red [$green+$red]$off Tool Successfully Updated! Type: inforecc";
    sleep 5;
    inforecc
  else
    echo -e "$red [$green✘$red]$off Update failed!";
    exit
  fi
}

if [ -d "/data/data/com.termux/files/usr/" ]; then
  banner
  echo -e "$red [$green+$red]$off inforecc will be updated";
  termux
elif [ -d "/usr/bin/" ]; then
  banner
  echo -e "$red [$green+$red]$off inforecc will be updated";
  linux
fi
