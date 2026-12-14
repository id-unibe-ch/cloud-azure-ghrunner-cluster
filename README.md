# cloud-azure-ghrunner-cluster

Runner scale sets use the `ghrunner-unibe` chart. Version `0.1.11` schedules
hourly rotation of one idle runner per scale set so new runner pods pull the
latest image behind the mutable `main` tag. The chart version must be published
from `cloud-azure-ghrunner-chart` before Flux can apply the updated HelmRelease.