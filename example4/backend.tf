terraform {
    backend "s3" {
       bucket = "devops-tf-state-tirtharaj"
       key = "terraform/backend"
       region = "us-east-1"
    }
}
