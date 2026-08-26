#YAML #Code #Container
```yaml
services:
  nginx1:
    image: nginx:latest
    volumes:
      - type: volume
        source: vooooooooooooooooooooolume10
        target: /app
      - type: bind
        source: /Bash.sh
        target: /var/bash.sh
      - type: tmpfs
        target: /etc/secondBash.sh
  nginx2:
    image: nginx:latest
    volumes:
      - vooooooooooooooooooooolume10:/app
volumes:
  vooooooooooooooooooooolume10:
```