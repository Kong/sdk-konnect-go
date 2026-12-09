# UpdateGroupKeyBodyEntityType

Optional. If present, `id` must refer to an entity of this type. Owners are always principals, so `group` is rejected with a 400.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.UpdateGroupKeyBodyEntityTypePrincipal

// Open enum: custom values can be created with a direct type cast
custom := components.UpdateGroupKeyBodyEntityType("custom_value")
```


## Values

| Name                                    | Value                                   |
| --------------------------------------- | --------------------------------------- |
| `UpdateGroupKeyBodyEntityTypePrincipal` | principal                               |
| `UpdateGroupKeyBodyEntityTypeGroup`     | group                                   |