# BRKCX-2873 demo: Network-as-Code repository

Data model for the Cisco Live session *Outpace the Threat: Programming Network
Resilience with Cisco IQ APIs*. The companion repository
[BRKCX-2873-IQ-API](https://github.com/oboehmer/BRKCX-2873-IQ-API) queries Cisco IQ for
devices affected by the IOS-XE Web UI advisories, enriches them from NetBox, and opens
pull requests against this repository that switch the HTTP server off:

```yaml
iosxe:
  devices:
    - name: sw-ams-02
      configuration:
        system:
          http:
            server: false
            secure_server: false
```

## Tooling

Everything runs through [`nac`](https://github.com/netascode/nac):

```bash
uv tool install nac-cli
nac setup      # check prerequisites
nac init       # fetch the netascode/nac-iosxe module (ships the schema)
nac validate   # validate data/ against the module's schema
nac plan       # needs devices with a host and IOSXE_USERNAME / IOSXE_PASSWORD
nac apply
```

## Pipeline

| Workflow | Runs | Does |
|---|---|---|
| `validate.yml` | every pull request and push to main | `nac validate` on a GitHub-hosted runner |
| `deploy.yml` | when `DEPLOY_ENABLED=true` | plan commented on the PR; apply after merge, gated by the `production` environment, on a self-hosted runner that can reach the devices |

The demo devices are invented, so the plan and apply stages are off by default.
Enable them with a lab router, a self-hosted runner labelled `iosxe-lab`, and the
secrets `IOSXE_USERNAME` and `IOSXE_PASSWORD`.
