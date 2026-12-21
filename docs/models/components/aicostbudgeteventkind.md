# AICostBudgetEventKind

What a budget event records:

- `override_created`: an override was created.
- `override_updated`: a `PUT` or `PATCH` changed an override.
- `override_ended`: the end operation or a budget replacement stopped an active override.
- `override_cancelled`: the end operation or a budget replacement cancelled a scheduled override.
- `override_deleted`: a `DELETE` or the deletion of its budget removed an override.
- `override_started`: a scheduled override's `validity.starts_at` passed.
- `override_expired`: an active override's `validity.ends_at` passed.
- `budget_updated`: a replacement changed a limit budget's `limit`, `scope`, or `window`.
- `threshold_crossed`: a budget's notification rule recorded a firing.

Later releases add kinds, so a client skips a kind it doesn't know.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.AICostBudgetEventKindOverrideCreated

// Open enum: custom values can be created with a direct type cast
custom := components.AICostBudgetEventKind("custom_value")
```


## Values

| Name                                     | Value                                    |
| ---------------------------------------- | ---------------------------------------- |
| `AICostBudgetEventKindOverrideCreated`   | override_created                         |
| `AICostBudgetEventKindOverrideUpdated`   | override_updated                         |
| `AICostBudgetEventKindOverrideEnded`     | override_ended                           |
| `AICostBudgetEventKindOverrideCancelled` | override_cancelled                       |
| `AICostBudgetEventKindOverrideDeleted`   | override_deleted                         |
| `AICostBudgetEventKindOverrideStarted`   | override_started                         |
| `AICostBudgetEventKindOverrideExpired`   | override_expired                         |
| `AICostBudgetEventKindBudgetUpdated`     | budget_updated                           |
| `AICostBudgetEventKindThresholdCrossed`  | threshold_crossed                        |