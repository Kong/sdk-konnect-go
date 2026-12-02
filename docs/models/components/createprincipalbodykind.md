# CreatePrincipalBodyKind

Kind of the principal. When both `kind` and the deprecated `type` are omitted, the principal is a `principal`.
Immutable after creation. `kind` and the deprecated `type` may both be supplied only if they are identical; otherwise the request is rejected with a 400.


## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.CreatePrincipalBodyKindPrincipal

// Open enum: custom values can be created with a direct type cast
custom := components.CreatePrincipalBodyKind("custom_value")
```


## Values

| Name                               | Value                              |
| ---------------------------------- | ---------------------------------- |
| `CreatePrincipalBodyKindPrincipal` | principal                          |
| `CreatePrincipalBodyKindUser`      | user                               |
| `CreatePrincipalBodyKindAgent`     | agent                              |