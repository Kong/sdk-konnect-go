# KongGroupKind

Classifies the kind of group. There are three group kinds: `group`,
`team`, and `project`. `group` is the default policy-attachment point
for access across principals. `team` is a node of the organization
chart: its members are principals of kind `user` and other `team`
groups, and it may carry a `team_manager` custom identity referencing
a principal of kind `user`. `project` groups `user` and `agent`
principals. Groups do not admit groups or projects as members, and
projects cannot be members of groups.

Teams come from the organization import; of the three group kinds,
only `group` and `project` are mutable through this API.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.KongGroupKindGroup

// Open enum: custom values can be created with a direct type cast
custom := components.KongGroupKind("custom_value")
```


## Values

| Name                   | Value                  |
| ---------------------- | ---------------------- |
| `KongGroupKindGroup`   | group                  |
| `KongGroupKindTeam`    | team                   |
| `KongGroupKindProject` | project                |