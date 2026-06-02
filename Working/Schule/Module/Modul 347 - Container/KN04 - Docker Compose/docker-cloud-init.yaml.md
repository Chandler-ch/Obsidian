#Docker #Container #YAML #Code 
```yaml
#cloud-config
# source: https://gist.github.com/syntaqx/9dd3ff11fb3d48b032c84f3e31af9163
users:
  - name: ubuntu
    sudo: ALL=(ALL) NOPASSWD:ALL
    groups: users, admin
    home: /home/ubuntu
    shell: /bin/bash
    ssh_authorized_keys:
      - ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCUBo+qnNu5xxM9vfz4C04M36FHxHNrEMdm5TkFj1/SfVtqunlUOeMpu7nFCZZKnX8HYwf/MkjcBiTYAgncxku8grwl6XuW/pcvmb6/ghSIaw4xtRRSzit7omqJ5d8kXB3+Nd1aaMHsjfly4nkaqswhySVXQqr8Hw6DbWVw8jLLVKEE+5NZHY33hJkhJwK4blCllsGpmQaKi1qxjsN0hZOWNK01iJAydwD8t2xJ0NOYbq8Qas5IyPnRN7SPxvEhIP6WLQ6Ym6Dmf8FwNW1cHLTKabgjzt5f/HKUkKS89dPd3fn4nnFli1BOMECGUIvVlOw2pQNri7+04OOfn2FGlqr5 teacher
      - ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCb2wlmwYd5GCij5iXVyUx8ytS/3w2JLIj+bP+0o8uCcK9WJReSHL9WyyhY0jfLVdw2s0mM+Zjl4EbGsULPzATfufeKXmISO+rwV4Ecb2WbqihL2EwYiImw4ZS7slKOqadXSN/hEvO6edDVKZ6j/t+lu1IsS6Wr53WXT1oTC9VfnqmiLhq93i+NmZVgqH5LFNRu6Ze1oervVHCT9kUqCo5hvgQsiBntSzZQuThbgw+gzyxajAKuTHnsxJwiXZeIWi4o9enoNYpIyStMSf/R4aXh07cKnIiSn0ehG3usOdTZS5AvclV97qHMEw8aga+VwZlfCVRqZDMsMpdAWPxNM3wT schuler
ssh_pwauth: false
disable_root: false
package_update: true
package_upgrade: true
groups:
  - docker
system_info:
  default_user:
    groups: [docker]
packages:
  - apt-transport-https
  - ca-certificates
  - curl
  - gnupg
  - lsb-release
  - unattended-upgrades
final_message: "The system is finally up, after $UPTIME seconds"
write_files:
  - path: /var/php/info.php
    content: |
      <?php
      phpinfo();
      ?>
  - path: /var/php/db.php
    content: |
      <?php
        $servername = "m347-kn04a-database";
        $username = "root";
        $password = "password123";
        $dbname = "kn04a-database";
        // Create connection
        $conn = new mysqli($servername, $username, $password, $dbname);
        // Check connection
        if ($conn->connect_error) {
                die("Connection failed: " . $conn->connect_error);
        }
        $sql = "select Host, User from mysql.user;";
        $result = $conn->query($sql);
        while($row = $result->fetch_assoc()){
                echo($row["Host"] . " / " . $row["User"] . "<br />");
        }
        //var_dump($result);
      ?>
  - path: /var/php/Dockerfile
    content: |
      FROM php:8.0-apache
      WORKDIR /var/www/html
      COPY info.php .
      COPY db.php .
      RUN docker-php-ext-install mysqli
      RUN docker-php-ext-enable mysqli
  - path: /var/compose.yaml
    content: |
      services:
        database:
          container_name: m347-kn04a-database
          image: "mariadb:latest"
          ports:
            - "3306:3306"
          networks:
            - kn04b
          environment:
            MARIADB_DATABASE: kn04a-database
            MARIADB_ROOT_PASSWORD: password123
        web:
          container_name: m347-kn04b-web
          build: /var/php
          ports: 
            - "80:80"
          networks:
            - kn04b
      
      networks:
        kn04b:
          driver: bridge
          ipam:
            config:
            -
              subnet: 172.10.0.0/16
              ip_range: 172.10.5.0/24
              gateway: 172.10.5.254
runcmd:
  - mkdir -p /etc/apt/keyrings
  - curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
  - echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null
  - apt-get update
  - apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin
  - systemctl enable docker
  - systemctl start docker
  - cd /var
  - docker compose up
  - echo "didit"
```