terraform {
  cloud {

    organization = "ISIMM-TEST"

    workspaces {
      name = "eks"
    }
  }
}