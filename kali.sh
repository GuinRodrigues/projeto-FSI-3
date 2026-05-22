# Configurar rede
sudo ifconfig eth1 10.20.0.1 netmask 255.255.255.0 up

# Testar acessar juice-shop do CentOS
curl -I http://10.20.0.10:3000

# Abrir o OWASP ZAP
zaproxy &

# Configurar o browser para usar o proxy do ZAP
# Adicionar print

# No zap, painel Sites, right liuck no http://10.20.0.10:300
# Include in Context -> Default Context -> OK