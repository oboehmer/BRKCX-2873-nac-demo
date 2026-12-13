terraform {
  required_version = ">= 1.9.0"
}

# Credentials come from IOSXE_USERNAME / IOSXE_PASSWORD (see nac.yaml env.required
# in the module manifest). Devices need a `host` in the data model to be reachable.
module "iosxe" {
  source  = "netascode/nac-iosxe/iosxe"
  version = "~> 1.0"

  yaml_directories = ["data"]
}
