#Docker #YAML #Code #Container
```yaml
# Das ist das Image was gepullt und gebuilded werden soll
FROM nginx:latest
# Hier wird das Directory festgelegt in dem die Commands stattfinden
WORKDIR /usr/share/nginx/html
# Hier wird das File in das Workdirectory kopiert
COPY helloworld.html .
# Sagt, dass ein Container auf diese Ports hören wird.
# Die erste Zahl ist der Port der Lokal dann auf Localhost gehostet wird,
# während die zweite Zahl der Port ist, der dem Container gehört und seine Sachen hochlädt.
EXPOSE 80
```
