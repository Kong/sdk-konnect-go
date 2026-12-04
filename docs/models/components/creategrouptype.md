# ~~CreateGroupType~~

Deprecated: use `kind`. Classifies the kind of group to create. Only `group` and
`project` can be created under its legacy name. Teams come from the organization import.
When omitted or null, the group is a `group`.
In a request, `type` and `kind` may both be supplied only if they are identical; otherwise the request is rejected with a 400.

> :warning: **DEPRECATED**: This will be removed in a future release, please migrate away from it as soon as possible.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.CreateGroupTypeGroup
```


## Values

| Name                   | Value                  |
| ---------------------- | ---------------------- |
| `CreateGroupTypeGroup` | group                  |