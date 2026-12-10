terraform {
  backend "s3" {
    bucket  = "kubernete-s3-bucket-test1010"
    key     = "eks/vprofile-eks-cluster/terraform.tfstate"
    region  = "eu-north-1"
    encrypt = true
  }
}
