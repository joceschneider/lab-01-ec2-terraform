variable "aws_region" {
  description = "Regiao AWS do laboratorio"
  type        = string
  default     = "us-west-2"
}

variable "instance_type" {
  description = "Tipo da instancia EC2"
  type        = string
  default     = "t3.micro"
}

variable "instance_name" {
  description = "Nome da instancia EC2"
  type        = string
  default     = "vm-lab"
}

variable "ssh_cidr" {
  description = "Endereco IPv4 autorizado a acessar SSH, no formato /32"
  type        = string

  validation {
    condition = (
      can(cidrnetmask(var.ssh_cidr)) &&
      endswith(var.ssh_cidr, "/32")
    )
    error_message = "Informe um endereco IPv4 valido com prefixo /32."
  }
}

variable "key_name" {
  description = "Nome de um par de chaves EC2 existente na regiao selecionada"
  type        = string

  validation {
    condition     = length(trimspace(var.key_name)) > 0
    error_message = "Informe o nome de um par de chaves EC2 existente."
  }
}
