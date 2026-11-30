# Déploiement d'une instance EC2 avec Terraform

Infrastructure as code sur AWS : une instance Ubuntu 24.04 accessible en SSH
uniquement depuis mon IP, avec un state distant sécurisé.

## Ce que le projet crée
- Une paire de clés SSH (`aws_key_pair`)
- Un security group autorisant le port 22 depuis une seule IP
- Une instance EC2 `t3.micro` (AMI Ubuntu 24.04 trouvée dynamiquement)

## Choix techniques
- Terraform 1.9 exécuté dans Docker (aucune installation locale, version figée)
- State stocké dans S3 (versioning, chiffrement, accès public bloqué)
- Verrouillage du state avec DynamoDB
- Aucun secret dans le dépôt (clé publique et IP passées en variables)
- Pipeline GitHub Actions : fmt, validate et plan à chaque pull request

## Utilisation
```bash
terraform init
terraform plan  -var="public_key=$(cat ~/.ssh/tf-demo.pub)" -var="my_ip=$(curl -s ifconfig.me)"
terraform apply -var="public_key=$(cat ~/.ssh/tf-demo.pub)" -var="my_ip=$(curl -s ifconfig.me)"
terraform destroy -var="public_key=$(cat ~/.ssh/tf-demo.pub)" -var="my_ip=$(curl -s ifconfig.me)"
```

## Prérequis
- Docker, AWS CLI configuré
- Bucket S3 et table DynamoDB pour le backend (voir `backend.tf`)

## Pistes d'amélioration
- Pipeline CI/CD (GitHub Actions) avec `terraform plan` sur chaque pull request
- Découpage en modules
