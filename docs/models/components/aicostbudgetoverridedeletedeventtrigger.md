# AICostBudgetOverrideDeletedEventTrigger

`manual` for a `DELETE`, or `budget_deleted` for the deletion of the budget.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.AICostBudgetOverrideDeletedEventTriggerManual

// Open enum: custom values can be created with a direct type cast
custom := components.AICostBudgetOverrideDeletedEventTrigger("custom_value")
```


## Values

| Name                                                   | Value                                                  |
| ------------------------------------------------------ | ------------------------------------------------------ |
| `AICostBudgetOverrideDeletedEventTriggerManual`        | manual                                                 |
| `AICostBudgetOverrideDeletedEventTriggerBudgetDeleted` | budget_deleted                                         |