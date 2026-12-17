# AIGatewayAuthStrategyKeyAuthResponseSentinelRole

Sentinel role to use for Redis connections when the `redis` strategy is defined. Defining this value implies using Redis Sentinel.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.AIGatewayAuthStrategyKeyAuthResponseSentinelRoleAny

// Open enum: custom values can be created with a direct type cast
custom := components.AIGatewayAuthStrategyKeyAuthResponseSentinelRole("custom_value")
```


## Values

| Name                                                     | Value                                                    |
| -------------------------------------------------------- | -------------------------------------------------------- |
| `AIGatewayAuthStrategyKeyAuthResponseSentinelRoleAny`    | any                                                      |
| `AIGatewayAuthStrategyKeyAuthResponseSentinelRoleMaster` | master                                                   |
| `AIGatewayAuthStrategyKeyAuthResponseSentinelRoleSlave`  | slave                                                    |