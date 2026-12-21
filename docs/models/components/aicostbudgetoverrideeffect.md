# AICostBudgetOverrideEffect

How an override changes its budget's limit for the requests it matches:

- `add`: adds `amount` to the budget's limit. The addition follows changes to the budget's limit.
- `set`: raises the budget's limit to `limit` when `limit` is higher. It stays fixed when the budget's limit changes.
- `unlimited`: lifts the budget's limit. Spend still counts toward the budget.

An override never lowers its budget's limit. When several overrides match a request, a matching `unlimited` lifts the limit. Otherwise the limit is the highest of the budget's limit and the matching `set` limits, and every matching `add` adds its amount once.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.AICostBudgetOverrideEffectAdd

// Open enum: custom values can be created with a direct type cast
custom := components.AICostBudgetOverrideEffect("custom_value")
```


## Values

| Name                                  | Value                                 |
| ------------------------------------- | ------------------------------------- |
| `AICostBudgetOverrideEffectAdd`       | add                                   |
| `AICostBudgetOverrideEffectSet`       | set                                   |
| `AICostBudgetOverrideEffectUnlimited` | unlimited                             |