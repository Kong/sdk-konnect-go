# AICostNotificationDeliveryDeliveredStatus

For a Slack channel, Slack's webhook answered with a `2xx` status. For an email channel, the email was queued for every recipient at Konnect's email service. For a Konnect webhook channel, Konnect Notification Hub accepted the event for delivery. A later rejection, suppression, or bounce by the email service doesn't change this status, and neither does Konnect Notification Hub dropping the event later.

## Example Usage

```go
import (
	"github.com/Kong/sdk-konnect-go/models/components"
)

value := components.AICostNotificationDeliveryDeliveredStatusDelivered
```


## Values

| Name                                                 | Value                                                |
| ---------------------------------------------------- | ---------------------------------------------------- |
| `AICostNotificationDeliveryDeliveredStatusDelivered` | delivered                                            |