# AIGatewayIdentityProviderOpenIDConnectType

`client_id` uses the client id that the plugin selected for the request. `claim` uses the value of the claim in `claim`. `act_chain` uses `act.sub`, `act.act.sub`, and so on (RFC 8693). A verified `act.iss` at a level selects the issuer of that actor lookup. A level with no `act.iss` uses the token issuer.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.AIGatewayIdentityProviderOpenIDConnectTypeActChain

// Open enum: custom values can be created with a direct type cast
custom := components.AIGatewayIdentityProviderOpenIDConnectType("custom_value")
```


## Values

| Name                                                 | Value                                                |
| ---------------------------------------------------- | ---------------------------------------------------- |
| `AIGatewayIdentityProviderOpenIDConnectTypeActChain` | act_chain                                            |
| `AIGatewayIdentityProviderOpenIDConnectTypeClaim`    | claim                                                |
| `AIGatewayIdentityProviderOpenIDConnectTypeClientID` | client_id                                            |