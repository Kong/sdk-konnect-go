# AICostLimitBudgetInputPosture

What the budget does when spend reaches the limit. `advisory`, the default, lets spend continue past it. `enforce` refuses the requests the budget covers at the AI Gateways that have budget blocking turned on. The budget's `enforcement` says whether `enforce` applies.

A request that sets `enforce` fails with `400`, unless one of these holds:

- The organization has budget blocking turned on.
- The request replaces a budget whose stored posture is already `enforce`.

With `enforce`, the window must be at most 12 months.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.AICostLimitBudgetInputPostureAdvisory

// Open enum: custom values can be created with a direct type cast
custom := components.AICostLimitBudgetInputPosture("custom_value")
```


## Values

| Name                                    | Value                                   |
| --------------------------------------- | --------------------------------------- |
| `AICostLimitBudgetInputPostureAdvisory` | advisory                                |
| `AICostLimitBudgetInputPostureEnforce`  | enforce                                 |