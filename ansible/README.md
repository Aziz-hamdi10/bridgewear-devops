# Bridgewear — Ansible Kubernetes AWS

Fresh Ubuntu EC2 only, one control plane and one or more workers. Kubernetes v1.35, containerd, Flannel. No application deployment yet. Flannel uses the latest release URL (not pinned). The containerd role replaces its configuration with a generated default with systemd cgroups; do not run on an existing custom runtime without reviewing it.

## Windows CMD: update inventory after extracting

From the project Terraform directory, using the correct AWS account/workspace:

```cmd
terraform output -raw ansible_inventory > ..\ansible\inventory.ini
```

The included inventory contains the last provided addresses; refresh it after EC2 restart or recreation. Verify SSH port 22 from your current public IP and private traffic between nodes (including TCP 6443 and UDP 8472). Never commit credentials or private keys.

## Ubuntu WSL

```bash
sudo apt update
sudo apt install -y ansible
cd /mnt/c/Users/lolaz/OneDrive/Bureau/projetdev/ansible
export ANSIBLE_CONFIG="$PWD/ansible.cfg"
ansible all -i inventory.ini --private-key ~/.ssh/labsuser.pem -m ping
ansible-playbook -i inventory.ini site.yml --syntax-check
ansible-playbook -i inventory.ini --private-key ~/.ssh/labsuser.pem site.yml
```

Explicit ANSIBLE_CONFIG is useful on WSL because Ansible can ignore config in a world-writable working directory. Verify SSH fingerprints. Use the PEM corresponding to the current AWS account, stored under Linux ~/.ssh with mode 600.

## Verification

SSH to the current master public IP, then `kubectl get nodes -o wide` and `kubectl get pods -A`. Both nodes should be Ready. If installation partially fails, inspect the error before retrying or resetting kubeadm. No automatic reset or destructive cleanup is included.

Next: registry, persistent storage, Traefik, Metrics Server and Helm deployment. This archive has no AWS credentials and has not been run on EC2.
