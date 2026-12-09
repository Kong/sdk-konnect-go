# KongEntityType

Which collection of endpoints manages the entity: a `principal` is managed under
`/directories/{directoryId}/principals/{principalId}`, a `group` under
`/directories/{directoryId}/groups/{groupId}`. This is distinct from `kind`, which classifies the entity.
A stored type this API does not recognize is reported as `principal`.


## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.KongEntityTypePrincipal

// Open enum: custom values can be created with a direct type cast
custom := components.KongEntityType("custom_value")
```


## Values

| Name                      | Value                     |
| ------------------------- | ------------------------- |
| `KongEntityTypePrincipal` | principal                 |
| `KongEntityTypeGroup`     | group                     |