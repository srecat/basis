terraform {
  required_version = ">= 1.0"
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "2.5.1"
    }
  }
}

module "hello" {
  source   = "./modules/hello"
  filename = "${path.module}/hello.txt"
  content  = "Hello from Terraform Module!"
}

output "module_output" {
  value = module.hello.file_path
}
