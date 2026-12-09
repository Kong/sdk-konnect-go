# KongPrincipalKind

Classifies the kind of principal. `principal` is an unclassified principal, `user` is a human
in the organization, and `agent` is a deployed AI agent.
A stored type this API does not recognize is reported as `principal`.


## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.KongPrincipalKindPrincipal

// Open enum: custom values can be created with a direct type cast
custom := components.KongPrincipalKind("custom_value")
```


## Values

| Name                         | Value                        |
| ---------------------------- | ---------------------------- |
| `KongPrincipalKindPrincipal` | principal                    |
| `KongPrincipalKindUser`      | user                         |
| `KongPrincipalKindAgent`     | agent                        |