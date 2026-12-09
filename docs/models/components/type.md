# Type

Whether the channel sends email, posts to Slack, or publishes to Konnect Notification Hub.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.TypeEmail

// Open enum: custom values can be created with a direct type cast
custom := components.Type("custom_value")
```


## Values

| Name                 | Value                |
| -------------------- | -------------------- |
| `TypeEmail`          | email                |
| `TypeSlack`          | slack                |
| `TypeKonnectWebhook` | konnect_webhook      |