# Reason

Why a `not_enforced` budget blocks nothing, and `null` in every other state.

- `no_gateway`: the organization has budget blocking turned on for no AI Gateway.
- `scope_not_evaluable`: the budget's window is longer than 12 months, or a gateway can't tell for any request that the budget covers it. The fields in `unread_fields` cause the second case.
- `outranked`: no longer reported. Blocking ignores budget priority, so no budget outranks another. The value will be removed with `priority`.
- `rule_limit`: the budget has reached its limit, but the size limits on the gateway's rules leave no room for its rule.
- `delivery_failed`: at least one gateway with blocking on isn't receiving new rules. The last check or update of its rules failed, a data plane rejected them, or the gateway no longer has the enforcement plugin's policy. Requests through that gateway that the current rules would refuse pass, while the other gateways keep blocking. A gateway that still has its policy keeps the rules it loaded last. A block it received before the failure can still refuse requests until its window ends. A gateway without its policy blocks nothing until a client turns blocking on for it again. The gateway's enforcement plugin names the error.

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
| `ReasonDeliveryFailed`    | delivery_failed           |