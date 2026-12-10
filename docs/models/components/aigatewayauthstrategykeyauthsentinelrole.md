# AIGatewayAuthStrategyKeyAuthSentinelRole

Sentinel role to use for Redis connections when the `redis` strategy is defined. Defining this value implies using Redis Sentinel.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.AIGatewayAuthStrategyKeyAuthSentinelRoleAny

// Open enum: custom values can be created with a direct type cast
custom := components.AIGatewayAuthStrategyKeyAuthSentinelRole("custom_value")
```


## Values

| Name                                             | Value                                            |
| ------------------------------------------------ | ------------------------------------------------ |
| `AIGatewayAuthStrategyKeyAuthSentinelRoleAny`    | any                                              |
| `AIGatewayAuthStrategyKeyAuthSentinelRoleMaster` | master                                           |
| `AIGatewayAuthStrategyKeyAuthSentinelRoleSlave`  | slave                                            |