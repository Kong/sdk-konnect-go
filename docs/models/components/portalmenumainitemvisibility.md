# PortalMenuMainItemVisibility

Whether a menu item is public or private. Private menu items are only accessible to authenticated developers.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.PortalMenuMainItemVisibilityPublic

// Open enum: custom values can be created with a direct type cast
custom := components.PortalMenuMainItemVisibility("custom_value")
```


## Values

| Name                                  | Value                                 |
| ------------------------------------- | ------------------------------------- |
| `PortalMenuMainItemVisibilityPublic`  | public                                |
| `PortalMenuMainItemVisibilityPrivate` | private                               |