sudo apt update

sudo apt install -y apt-transport-https ca-certificates curl software-properties-common

curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -

sudo add-apt-repository "deb [arch=amd64] https://download.docker.com/linux/ubuntu bionic stable"

sudo apt update

sudo apt install -y docker-ce

sudo usermod -aG docker $USER

sudo docker swarm init --advertise-addr 192.168.56.20
sudo docker swarm join-token worker -q > /home/vagrant/app/token.txt