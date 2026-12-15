variable "tenancy_ocid" {
  description = "OCID of the OCI tenancy"
  type        = string
  sensitive   = true
}

variable "user_ocid" {
  description = "OCID of the OCI user used by Terraform"
  type        = string
  sensitive   = true
}

variable "fingerprint" {
  description = "Fingerprint of the OCI API signing key"
  type        = string
  sensitive   = true
}

variable "private_key_path" {
  description = "Local path to the OCI API private key PEM file"
  type        = string
  sensitive   = true
}

variable "region" {
  description = "OCI region for the lab"
  type        = string
  default     = "sa-saopaulo-1"
}

variable "compartment_ocid" {
  description = "OCID of the compartment where lab resources will be created"
  type        = string
  sensitive   = true
}

variable "project_name" {
  description = "Prefix used in resource display names and tags"
  type        = string
  default     = "ronaldo-oci-lab"
}

variable "vcn_cidr" {
  description = "CIDR block for the lab VCN"
  type        = string
  default     = "10.40.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.40.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  type        = string
  default     = "10.40.2.0/24"
}

variable "allowed_ssh_cidr" {
  description = "Public IP allowed to SSH into future lab instances, in CIDR notation"
  type        = string

  validation {
    condition     = can(cidrhost(var.allowed_ssh_cidr, 0)) && var.allowed_ssh_cidr != "0.0.0.0/0"
    error_message = "allowed_ssh_cidr must be a valid CIDR and must not be 0.0.0.0/0."
  }
}
