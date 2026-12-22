# AICostAddBudgetOverrideState

Where an override stands at the time of the request. The service derives it from `validity` and `cancelled_at`:

- `scheduled`: `validity.starts_at` is still ahead, and the override isn't cancelled.
- `active`: the override applies, from `validity.starts_at` until `validity.ends_at`, or indefinitely when `ends_at` is `null`.
- `ended`: `validity.ends_at` has passed.
- `cancelled`: `cancelled_at` is set, and the override never applied.

The first of `cancelled`, `ended`, `active`, and `scheduled` that holds decides the state.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.AICostAddBudgetOverrideStateScheduled

// Open enum: custom values can be created with a direct type cast
custom := components.AICostAddBudgetOverrideState("custom_value")
```


## Values

| Name                                    | Value                                   |
| --------------------------------------- | --------------------------------------- |
| `AICostAddBudgetOverrideStateScheduled` | scheduled                               |
| `AICostAddBudgetOverrideStateActive`    | active                                  |
| `AICostAddBudgetOverrideStateEnded`     | ended                                   |
| `AICostAddBudgetOverrideStateCancelled` | cancelled                               |