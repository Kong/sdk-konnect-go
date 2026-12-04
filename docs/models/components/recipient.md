# Recipient

The recipient the alert goes to.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.RecipientSubject

// Open enum: custom values can be created with a direct type cast
custom := components.Recipient("custom_value")
```


## Values

| Name                   | Value                  |
| ---------------------- | ---------------------- |
| `RecipientSubject`     | subject                |
| `RecipientTeamManager` | team_manager           |