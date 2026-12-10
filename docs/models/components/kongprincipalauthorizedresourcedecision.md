# KongPrincipalAuthorizedResourceDecision

The access decision the access policies make for the principal on the resource:
- `allow`: a policy permits the action and none forbids it.
- `deny`: a policy forbids the action, or none permits it.
- `conditional`: not implemented yet, and not returned. Reserved for a














  decision that depends on the request, such as its source address or
  headers, and can only be made when a request is made.


## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.KongPrincipalAuthorizedResourceDecisionAllow

// Open enum: custom values can be created with a direct type cast
custom := components.KongPrincipalAuthorizedResourceDecision("custom_value")
```


## Values

| Name                                                 | Value                                                |
| ---------------------------------------------------- | ---------------------------------------------------- |
| `KongPrincipalAuthorizedResourceDecisionAllow`       | allow                                                |
| `KongPrincipalAuthorizedResourceDecisionDeny`        | deny                                                 |
| `KongPrincipalAuthorizedResourceDecisionConditional` | conditional                                          |