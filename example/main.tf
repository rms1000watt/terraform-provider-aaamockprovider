# Copyright (c) HashiCorp, Inc.
# SPDX-License-Identifier: MPL-2.0

terraform {
  # This is for testing stategraph.com
  backend "http" {
    address = "http://localhost:8080/api/v1/states/backend/26308e11-ddd1-4072-ae57-b13c4d0d69b0"

    # export TF_HTTP_USERNAME="session"
    # export TF_HTTP_PASSWORD="REDACTED.REDACTED.REDACTED"
  }

  required_providers {
    aaamockprovider = {
      source = "rms1000watt/aaamockprovider"
    }
  }
}

provider "aaamockprovider" {}

resource "aaamockprovider_example" "a0" {
  key_one   = "one"
  key_two   = "two"
  key_three = "three3"
}

resource "aaamockprovider_example" "a1" {
  key_one   = aaamockprovider_example.a0.key_one
  key_two   = aaamockprovider_example.a0.key_two
  key_three = aaamockprovider_example.a0.key_three
}

resource "aaamockprovider_example" "a2" {
  key_one   = aaamockprovider_example.a1.key_one
  key_two   = aaamockprovider_example.a1.key_two
  key_three = aaamockprovider_example.a1.key_three
}

resource "aaamockprovider_example" "a3" {
  key_one   = aaamockprovider_example.a2.key_one
  key_two   = aaamockprovider_example.a2.key_two
  # key_three = aaamockprovider_example.a2.key_three
  key_three = "three"
}

resource "aaamockprovider_example" "b0" {
  key_one   = "one"
  key_two   = "two"
  key_three = "three"
}

resource "aaamockprovider_example" "c0" {
  key_one   = "one"
  key_two   = "two"
  key_three = "three"
}
