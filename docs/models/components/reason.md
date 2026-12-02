# Reason

Why a `not_enforced` budget blocks nothing, and `null` in every other state.

- `no_gateway`: the organization has budget blocking turned on for no AI Gateway.
- `scope_not_evaluable`: a gateway can't tell for any request that the budget covers it, because of the fields in `unread_fields`, or the budget's window is longer than 12 months.
- `outranked`: a higher-priority budget, named in `outranked_by`, could cover every caller, so this budget's rule could never apply.
- `rule_limit`: the budget has reached its limit, but the size limits on the gateway's rules leave no room for its rule.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.ReasonNoGateway

// Open enum: custom values can be created with a direct type cast
custom := components.Reason("custom_value")
```


## Values

| Name                      | Value                     |
| ------------------------- | ------------------------- |
| `ReasonNoGateway`         | no_gateway                |
| `ReasonScopeNotEvaluable` | scope_not_evaluable       |
| `ReasonOutranked`         | outranked                 |
| `ReasonRuleLimit`         | rule_limit                |