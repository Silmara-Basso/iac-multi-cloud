# Use the official Ubuntu image as a base
FROM ubuntu:latest

# Update system packages and install necessary dependencies
RUN apt-get update && \
    apt-get install -y wget unzip curl git sudo openssh-client iputils-ping

# Define the Terraform version (adjust as needed)
ENV TERRAFORM_VERSION=1.8.2

# Download and install Terraform
RUN wget https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip && \
    unzip terraform_${TERRAFORM_VERSION}_linux_amd64.zip && \
    mv terraform /usr/local/bin/ && \
    rm terraform_${TERRAFORM_VERSION}_linux_amd64.zip

# Create the /iac folder as a mount point for a volume
RUN mkdir /iac
VOLUME /iac

# Define the default command to run when the container starts
CMD ["/bin/bash"]
