# Configurar rede
sudo ifconfig enp0s8 10.20.0.10 netmask 255.255.255.0 up

# Clear Iptables
iptables -F
iptables -X
iptables -t nat -F
iptables -t nat -X
iptables -t mangle -F
iptables -t mangle -X

# Disable firewall
systemctl stop firewalld
systemctl disable firewalld

# Install Juice-shop
nvm install 22

git clone https://github.com/juice-shop/juice-shop.git --depth 1
cd juice-shop
npm install
npm start

# Remover doker 
docker rm -f $(docker ps -aq)

# Inciar docker
docker run -d --network host docker.io/bkimminich/juice-shop