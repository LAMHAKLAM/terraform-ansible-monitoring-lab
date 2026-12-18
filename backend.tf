terraform {
  backend "s3" {
    bucket       = "terraform-state-lab-110386749279"
    key          = "lab/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}
