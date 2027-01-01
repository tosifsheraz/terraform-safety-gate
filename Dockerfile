FROM hashicorp/terraform:1.9

LABEL org.opencontainers.image.source="https://github.com/tosifsheraz/terraform-safety-gate"
LABEL org.opencontainers.image.description="Lightweight Terraform safety gate container"

WORKDIR /workspace
ENTRYPOINT ["terraform"]
CMD ["version"]
