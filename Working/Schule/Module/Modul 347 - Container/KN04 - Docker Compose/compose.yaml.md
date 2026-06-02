#YAML #MariaDB #Code #Container
```yaml
#FROM mariadb
# Environment Variables
#ENV MARIADB_ROOT_PASSWORD="password123"
#ENV MARIADB_DATABASE="kn02b-database"
#EXPOSE 3306:3306
services:
  database:
    container_name: m347-kn04a-database
    image: "chandler2/m347:KN02db"
    ports:
      - "3306:3306"
    networks:
      - kn04a
    environment:
      MARIADB_DATABASE: kn04a-database
      MARIADB_ROOT_PASSWORD: password123
  web:
    container_name: m347-kn04a-web
#    build: /php
    image: "chandler2/m347:KN02php"
    ports: 
      - "80:80"
    networks:
      - kn04a
networks:
  kn04a:
    driver: bridge
    ipam:
      config:
        - 
          subnet: 172.10.0.0/16
#          ip_range: 172.10.5.0/24
          ip_range: 172.10.6.0/24
          gateway: 172.10.5.254
```