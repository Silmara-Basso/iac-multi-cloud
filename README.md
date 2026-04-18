# iac-databricks
Databricks Cluster Deploy with Terraform for Distributed Processing.


# Instructions

### Create a virtual machine for Terraform
```
docker build -t lab-terraform-image:l2 .

docker run -dit --name lab-l2 -v ./IaC:/iac lab-terraform-image:l2 /bin/bash

terraform version
```


### Execute the instructions below inside the Docker container


Instalação do Databricks CLI
```
curl -fsSL https://raw.githubusercontent.com/databricks/setup-cli/main/install.sh | sh
```

Configurar a autenticação:
```
databricks configure --token
```

Run the Terraform and validate it on the Databricks portal.

```
terraform init

terraform validate

terraform plan

terraform apply

terraform destroy
```

