#!/usr/bin/env bash

cd ~

sudo apt-get update


sudo apt-get install build-essential linux-headers-$(uname -r) -y

echo '[*] Install tmux'

sudo apt install tmux wget -y

echo '[*] Install custom conf tmux'

git clone https://github.com/gpakosz/.tmux.git
ln -s -f .tmux/.tmux.conf
cp .tmux/.tmux.conf.local .
# cp ./setupVM/conf/.tmux.conf.local .

sudo apt install vim -y
git clone --depth=1 https://github.com/amix/vimrc.git ~/.vim_runtime
sh ~/.vim_runtime/install_awesome_vimrc.sh

cp ./setupVM/conf/.vimrc ~/.vim_runtime/my_configs.vim
echo '[*] Install ctf-tools'

if [ -d ~/.oh-my-zsh ]; then
    echo "oh-my-zsh is installed"
else
    echo '[*] Install zsh & oh my zsh'
    sudo apt install zsh -y 
    echo '[*] Now install oh my zsh run this command `sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"`



