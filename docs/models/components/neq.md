# Neq

The value to exclude.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.NeqOverrideCreated

// Open enum: custom values can be created with a direct type cast
custom := components.Neq("custom_value")
```


## Values

| Name                   | Value                  |
| ---------------------- | ---------------------- |
| `NeqOverrideCreated`   | override_created       |
| `NeqOverrideUpdated`   | override_updated       |
| `NeqOverrideEnded`     | override_ended         |
| `NeqOverrideCancelled` | override_cancelled     |
| `NeqOverrideDeleted`   | override_deleted       |
| `NeqOverrideStarted`   | override_started       |
| `NeqOverrideExpired`   | override_expired       |
| `NeqBudgetUpdated`     | budget_updated         |
| `NeqThresholdCrossed`  | threshold_crossed      |