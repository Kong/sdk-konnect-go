# ~~ReplaceGroupBodyType~~

Deprecated: use `kind`. Type of the group. Immutable after creation. Teams come from the
organization import; only `group` and `project` are mutable under its legacy name.


> :warning: **DEPRECATED**: This will be removed in a future release, please migrate away from it as soon as possible.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.ReplaceGroupBodyTypeGroup

// Open enum: custom values can be created with a direct type cast
custom := components.ReplaceGroupBodyType("custom_value")
```


## Values

| Name                          | Value                         |
| ----------------------------- | ----------------------------- |
| `ReplaceGroupBodyTypeGroup`   | group                         |
| `ReplaceGroupBodyTypeTeam`    | team                          |
| `ReplaceGroupBodyTypeProject` | project                       |