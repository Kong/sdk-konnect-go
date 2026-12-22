# SyncStatus

Whether the gateway holds the organization's current blocking rules:

- `in_sync`: at the service's last check or update, the gateway held the current rules.
- `pending`: at the last check or update, the gateway held an earlier rule set. A later update brings the current one.
- `failing`: the last check or update failed, or the gateway no longer had the plugin's policy. `last_error` says why. The gateway receives no new rules until an update succeeds.
- `rejected`: a data plane rejected the configuration and kept its previous one.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.SyncStatusPending

// Open enum: custom values can be created with a direct type cast
custom := components.SyncStatus("custom_value")
```


## Values

| Name                 | Value                |
| -------------------- | -------------------- |
| `SyncStatusPending`  | pending              |
| `SyncStatusInSync`   | in_sync              |
| `SyncStatusFailing`  | failing              |
| `SyncStatusRejected` | rejected             |