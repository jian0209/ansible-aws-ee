FROM quay.io/ansible/awx-ee:latest

ENV ANSIBLE_COLLECTION_AWS_VERSION=10.1.2

USER root

# Install build dependencies
RUN dnf upgrade -y --setopt=sslverify=false > /dev/null \
    && dnf install -y --setopt=sslverify=false \
    openssl \
    unzip \
    > /dev/null \
    && dnf clean all

# Ensure the latest version of Ansible is used
RUN pip3 install ansible-core --upgrade

# Cloud: Amazon Web Services (AWS)
RUN pip3 install -r https://raw.githubusercontent.com/ansible-collections/amazon.aws/${ANSIBLE_COLLECTION_AWS_VERSION}/requirements.txt

# Cryptography
RUN pip3 install cryptography

# Fix a bug in the runner's home directory
RUN chown -R 1000:1000 /runner

# Drop back to the regular user (good practice)
USER 1000