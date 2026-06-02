#Kubernetes #YAML #Code #Container
```yaml
#cloud-config
# source: https://thenewstack.io/deploy-a-kubernetes-cluster-on-ubuntu-server-with-microk8s/
users:
  - name: ubuntu
    sudo: ALL=(ALL) NOPASSWD:ALL
    groups: users, admin, microk8s
    home: /home/ubuntu
    shell: /bin/bash
    ssh_authorized_keys:
      - ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCUBo+qnNu5xxM9vfz4C04M36FHxHNrEMdm5TkFj1/SfVtqunlUOeMpu7nFCZZKnX8HYwf/MkjcBiTYAgncxku8grwl6XuW/pcvmb6/ghSIaw4xtRRSzit7omqJ5d8kXB3+Nd1aaMHsjfly4nkaqswhySVXQqr8Hw6DbWVw8jLLVKEE+5NZHY33hJkhJwK4blCllsGpmQaKi1qxjsN0hZOWNK01iJAydwD8t2xJ0NOYbq8Qas5IyPnRN7SPxvEhIP6WLQ6Ym6Dmf8FwNW1cHLTKabgjzt5f/HKUkKS89dPd3fn4nnFli1BOMECGUIvVlOw2pQNri7+04OOfn2FGlqr5 teacher
      - ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCb2wlmwYd5GCij5iXVyUx8ytS/3w2JLIj+bP+0o8uCcK9WJReSHL9WyyhY0jfLVdw2s0mM+Zjl4EbGsULPzATfufeKXmISO+rwV4Ecb2WbqihL2EwYiImw4ZS7slKOqadXSN/hEvO6edDVKZ6j/t+lu1IsS6Wr53WXT1oTC9VfnqmiLhq93i+NmZVgqH5LFNRu6Ze1oervVHCT9kUqCo5hvgQsiBntSzZQuThbgw+gzyxajAKuTHnsxJwiXZeIWi4o9enoNYpIyStMSf/R4aXh07cKnIiSn0ehG3usOdTZS5AvclV97qHMEw8aga+VwZlfCVRqZDMsMpdAWPxNM3wT schuler
groups:
  - microk8s
system_info:
  default_user:
    groups: [microk8s]
ssh_pwauth: false
disable_root: false
package_update: true
package_upgrade: true
packages:
  - curl
runcmd:
  - sudo snap install microk8s --classic
  - mkdir /home/ubuntu/.kube
```