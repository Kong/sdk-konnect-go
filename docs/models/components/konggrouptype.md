# ~~KongGroupType~~

Deprecated: use `kind`. The group's kind under its legacy name: `group`, `team` or `project`.
When omitted or null, the group is a `group`. In a request, `type` and `kind` may both be
supplied only if they are identical; otherwise the request is rejected with a 400.

> :warning: **DEPRECATED**: This will be removed in a future release, please migrate away from it as soon as possible.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.KongGroupTypeGroup

// Open enum: custom values can be created with a direct type cast
custom := components.KongGroupType("custom_value")
```


## Values

| Name                   | Value                  |
| ---------------------- | ---------------------- |
| `KongGroupTypeGroup`   | group                  |
| `KongGroupTypeTeam`    | team                   |
| `KongGroupTypeProject` | project                |