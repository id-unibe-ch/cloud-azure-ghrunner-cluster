# cloud-azure-ghrunner-cluster

Runner scale sets use the `ghrunner-unibe` chart. Version `0.1.11` schedules
hourly rotation of one idle runner per scale set so new runner pods pull the
latest image behind the mutable `main` tag. The chart version must be published
from `cloud-azure-ghrunner-chart` before Flux can apply the updated HelmRelease.

## Runner Helm values

Edit `runners/overlays/base/helm-values.yaml` for values shared by every runner.
Each `runners/overlays/<runner>/helm-values.yaml` contains runner-specific values
and can override shared defaults. Kustomize generates separate ConfigMaps for
these files; the HelmRelease references the common ConfigMap first and the
runner ConfigMap second. Flux merges the values in that order. Nested maps can
be overridden by key, but lists (such as `github.template.spec.containers`)
must be replaced in full when overriding them for a runner.