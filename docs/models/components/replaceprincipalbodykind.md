# ReplacePrincipalBodyKind

Kind of the principal. Immutable after creation: omit it to keep the current kind, or send the current kind;
any other value is rejected with a 400. `kind` and the deprecated `type` may both be supplied only if they are identical; otherwise the request is rejected with a 400.


## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.ReplacePrincipalBodyKindPrincipal

// Open enum: custom values can be created with a direct type cast
custom := components.ReplacePrincipalBodyKind("custom_value")
```


## Values

| Name                                | Value                               |
| ----------------------------------- | ----------------------------------- |
| `ReplacePrincipalBodyKindPrincipal` | principal                           |
| `ReplacePrincipalBodyKindUser`      | user                                |
| `ReplacePrincipalBodyKindAgent`     | agent                               |