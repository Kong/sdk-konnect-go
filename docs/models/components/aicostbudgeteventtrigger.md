# AICostBudgetEventTrigger

What caused a budget event:

- `manual`: an authenticated write from the console or the API.
- `schedule`: a validity bound of an override passed.
- `budget_redefined`: a budget replacement changed what the budget's overrides are measured against, which stopped them.
- `budget_deleted`: the deletion of the budget removed its overrides.
- `threshold`: a notification rule recorded a firing.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.AICostBudgetEventTriggerManual

// Open enum: custom values can be created with a direct type cast
custom := components.AICostBudgetEventTrigger("custom_value")
```


## Values

| Name                                      | Value                                     |
| ----------------------------------------- | ----------------------------------------- |
| `AICostBudgetEventTriggerManual`          | manual                                    |
| `AICostBudgetEventTriggerSchedule`        | schedule                                  |
| `AICostBudgetEventTriggerBudgetRedefined` | budget_redefined                          |
| `AICostBudgetEventTriggerBudgetDeleted`   | budget_deleted                            |
| `AICostBudgetEventTriggerThreshold`       | threshold                                 |