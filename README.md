# inforcc
QUICK SETUP COMMANDS
# Clone the new repo (after you create it on GitHub)
git clone https://github.com/cyberwithmanveer/inforecc.git
cd inforecc

# If you don't have your own repo yet, just create the directory locally:
mkdir inforecc && cd inforecc

# Then copy all the files above into their respective locations

# Install on Linux/Kali:
chmod +x install.sh
sudo ./install.sh

# Or run portable:
perl inforecc.pl -h

# Examples:
perl inforecc.pl -i example.com
perl inforecc.pl -n +1234567890
perl inforecc.pl -l example.com
perl inforecc.pl -p
