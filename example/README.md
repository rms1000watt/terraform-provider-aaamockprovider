# Example: terraform-provider-aaamockprovider

## Usage

```bash
# build the provider
go install

# verify provider was created
ls -la ~/go/bin/terraform-provider-aaamockprovider

# backup your ~/.terraformrc
cp ~/.terraformrc ~/.terraformrcbak

# configure your ~/.terraformrc
cat << EOF > ~/.terraformrc
provider_installation {
  dev_overrides {
      "rms1000watt/aaamockprovider" = "/Users/ryan/go/bin"
    }

  direct {}
}
EOF

# go
tofu apply

```
