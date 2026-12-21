# Eq

The value to match.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.EqOverrideCreated

// Open enum: custom values can be created with a direct type cast
custom := components.Eq("custom_value")
```


## Values

| Name                  | Value                 |
| --------------------- | --------------------- |
| `EqOverrideCreated`   | override_created      |
| `EqOverrideUpdated`   | override_updated      |
| `EqOverrideEnded`     | override_ended        |
| `EqOverrideCancelled` | override_cancelled    |
| `EqOverrideDeleted`   | override_deleted      |
| `EqOverrideStarted`   | override_started      |
| `EqOverrideExpired`   | override_expired      |
| `EqBudgetUpdated`     | budget_updated        |
| `EqThresholdCrossed`  | threshold_crossed     |