# Notifications

## Overview

Operations related to notifications

### Available Operations

* [ListUserConfigurations](#listuserconfigurations) - List available user configurations
* [ListEventSubscriptions](#listeventsubscriptions) - List event subscriptions
* [CreateEventSubscription](#createeventsubscription) - Create a new subscription for an event
* [GetEventSubscription](#geteventsubscription) - Get subscription for an event
* [UpdateEventSubscription](#updateeventsubscription) - Update subscription for an event
* [DeleteEventSubscription](#deleteeventsubscription) - Delete subscription associated with event
* [ListNotifications](#listnotifications) - List available notifications
* [GetNotificationDetails](#getnotificationdetails) - Get notification details
* [UpdateNotification](#updatenotification) - Update notification
* [DeleteNotification](#deletenotification) - Delete notification
* [BulkNotifications](#bulknotifications) - Mark a list of notifications to a status

## ListUserConfigurations

List the events that the user can configure. An org scoped event that has no user channel is not part of this list: see list-org-configurations.

### Example Usage

<!-- UsageSnippet language="go" operationID="list-user-configurations" method="get" path="/v1/notifications/configurations" example="User Configurations List" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"log"
)

func main() {
    ctx := context.Background()

    s := sdkkonnectgo.New(
        sdkkonnectgo.WithSecurity(components.Security{
            PersonalAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.Notifications.ListUserConfigurations(ctx, nil)
    if err != nil {
        log.Fatal(err)
    }
    if res.UserConfigurationListResponse != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                                             | Type                                                                                                  | Required                                                                                              | Description                                                                                           |
| ----------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------- |
| `ctx`                                                                                                 | [context.Context](https://pkg.go.dev/context#Context)                                                 | :heavy_check_mark:                                                                                    | The context to use for the request.                                                                   |
| `filter`                                                                                              | [*components.ConfigurationFilterParameters](../../models/components/configurationfilterparameters.md) | :heavy_minus_sign:                                                                                    | Filters a collection of configurations.                                                               |
| `opts`                                                                                                | [][operations.Option](../../models/operations/option.md)                                              | :heavy_minus_sign:                                                                                    | The options for this request.                                                                         |

### Response

**[*operations.ListUserConfigurationsResponse](../../models/operations/listuserconfigurationsresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## ListEventSubscriptions

List event subscriptions.

### Example Usage

<!-- UsageSnippet language="go" operationID="list-event-subscriptions" method="get" path="/v1/notifications/configurations/{eventType}/subscriptions" example="Event Subscriptions List" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"log"
)

func main() {
    ctx := context.Background()

    s := sdkkonnectgo.New(
        sdkkonnectgo.WithSecurity(components.Security{
            PersonalAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.Notifications.ListEventSubscriptions(ctx, "invoice-ready")
    if err != nil {
        log.Fatal(err)
    }
    if res.EventSubscriptionListResponse != nil {
        switch res.EventSubscriptionListResponse.Meta.Type {
            case components.ListCursorMetaTypeCursorMeta:
                // res.EventSubscriptionListResponse.Meta.CursorMeta is populated
            case components.ListCursorMetaTypeListCursorMeta2:
                // res.EventSubscriptionListResponse.Meta.ListCursorMeta2 is populated
        }

    }
}
```

### Parameters

| Parameter                                                | Type                                                     | Required                                                 | Description                                              | Example                                                  |
| -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- |
| `ctx`                                                    | [context.Context](https://pkg.go.dev/context#Context)    | :heavy_check_mark:                                       | The context to use for the request.                      |                                                          |
| `eventType`                                              | `string`                                                 | :heavy_check_mark:                                       | Formatted string ID of the notification event.           | invoice-ready                                            |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |                                                          |

### Response

**[*operations.ListEventSubscriptionsResponse](../../models/operations/listeventsubscriptionsresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## CreateEventSubscription

Create a new user scoped subscription for an event. A user subscription accepts the IN_APP and EMAIL channels only. A request with another channel answers 400. The http channel is available for org scoped notifications only.

### Example Usage: Event Subscription

<!-- UsageSnippet language="go" operationID="create-event-subscription" method="post" path="/v1/notifications/configurations/{eventType}/subscriptions" example="Event Subscription" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"log"
)

func main() {
    ctx := context.Background()

    s := sdkkonnectgo.New(
        sdkkonnectgo.WithSecurity(components.Security{
            PersonalAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.Notifications.CreateEventSubscription(ctx, "invoice-ready", nil)
    if err != nil {
        log.Fatal(err)
    }
    if res.EventSubscriptionResponse != nil {
        // handle response
    }
}
```
### Example Usage: Example Request Body

<!-- UsageSnippet language="go" operationID="create-event-subscription" method="post" path="/v1/notifications/configurations/{eventType}/subscriptions" example="Example Request Body" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"log"
)

func main() {
    ctx := context.Background()

    s := sdkkonnectgo.New(
        sdkkonnectgo.WithSecurity(components.Security{
            PersonalAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.Notifications.CreateEventSubscription(ctx, "invoice-ready", &components.EventSubscription{
        Regions: []components.NotificationRegion{
            components.NotificationRegionUs,
            components.NotificationRegionEu,
        },
        Entities: []string{
            "control-plane-1",
            "control-plane-2",
        },
        Channels: []components.NotificationChannel{
            components.NotificationChannel{
                Type: components.NotificationChannelTypeInApp,
                Enabled: true,
            },
            components.NotificationChannel{
                Type: components.NotificationChannelTypeEmail,
                Enabled: true,
            },
        },
        Enabled: true,
        Name: "Control Plane Global",
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.EventSubscriptionResponse != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                     | Type                                                                          | Required                                                                      | Description                                                                   | Example                                                                       |
| ----------------------------------------------------------------------------- | ----------------------------------------------------------------------------- | ----------------------------------------------------------------------------- | ----------------------------------------------------------------------------- | ----------------------------------------------------------------------------- |
| `ctx`                                                                         | [context.Context](https://pkg.go.dev/context#Context)                         | :heavy_check_mark:                                                            | The context to use for the request.                                           |                                                                               |
| `eventType`                                                                   | `string`                                                                      | :heavy_check_mark:                                                            | Formatted string ID of the notification event.                                | invoice-ready                                                                 |
| `eventSubscription`                                                           | [*components.EventSubscription](../../models/components/eventsubscription.md) | :heavy_minus_sign:                                                            | Request body schema for creating/updating event subscription.                 |                                                                               |
| `opts`                                                                        | [][operations.Option](../../models/operations/option.md)                      | :heavy_minus_sign:                                                            | The options for this request.                                                 |                                                                               |

### Response

**[*operations.CreateEventSubscriptionResponse](../../models/operations/createeventsubscriptionresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## GetEventSubscription

Get subscription for an event.

### Example Usage

<!-- UsageSnippet language="go" operationID="get-event-subscription" method="get" path="/v1/notifications/configurations/{eventType}/subscriptions/{subscriptionId}" example="Event Subscription" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"log"
)

func main() {
    ctx := context.Background()

    s := sdkkonnectgo.New(
        sdkkonnectgo.WithSecurity(components.Security{
            PersonalAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.Notifications.GetEventSubscription(ctx, "invoice-ready", "<id>")
    if err != nil {
        log.Fatal(err)
    }
    if res.EventSubscriptionResponse != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                | Type                                                     | Required                                                 | Description                                              | Example                                                  |
| -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- |
| `ctx`                                                    | [context.Context](https://pkg.go.dev/context#Context)    | :heavy_check_mark:                                       | The context to use for the request.                      |                                                          |
| `eventType`                                              | `string`                                                 | :heavy_check_mark:                                       | Formatted string ID of the notification event.           | invoice-ready                                            |
| `subscriptionID`                                         | `string`                                                 | :heavy_check_mark:                                       | Subscription ID of the user configuration.               |                                                          |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |                                                          |

### Response

**[*operations.GetEventSubscriptionResponse](../../models/operations/geteventsubscriptionresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## UpdateEventSubscription

Update a user scoped subscription for an event. A user subscription accepts the IN_APP and EMAIL channels only. A request with another channel answers 400.

### Example Usage: Event Subscription

<!-- UsageSnippet language="go" operationID="update-event-subscription" method="patch" path="/v1/notifications/configurations/{eventType}/subscriptions/{subscriptionId}" example="Event Subscription" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"github.com/Kong/sdk-konnect-go/models/operations"
	"log"
)

func main() {
    ctx := context.Background()

    s := sdkkonnectgo.New(
        sdkkonnectgo.WithSecurity(components.Security{
            PersonalAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.Notifications.UpdateEventSubscription(ctx, operations.UpdateEventSubscriptionRequest{
        EventType: "invoice-ready",
        SubscriptionID: "<id>",
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.EventSubscriptionResponse != nil {
        // handle response
    }
}
```
### Example Usage: Example Request Body

<!-- UsageSnippet language="go" operationID="update-event-subscription" method="patch" path="/v1/notifications/configurations/{eventType}/subscriptions/{subscriptionId}" example="Example Request Body" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"github.com/Kong/sdk-konnect-go/models/operations"
	"log"
)

func main() {
    ctx := context.Background()

    s := sdkkonnectgo.New(
        sdkkonnectgo.WithSecurity(components.Security{
            PersonalAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.Notifications.UpdateEventSubscription(ctx, operations.UpdateEventSubscriptionRequest{
        EventType: "invoice-ready",
        SubscriptionID: "<id>",
        EventSubscription: &components.EventSubscription{
            Regions: []components.NotificationRegion{
                components.NotificationRegionUs,
                components.NotificationRegionEu,
            },
            Entities: []string{
                "control-plane-1",
                "control-plane-2",
            },
            Channels: []components.NotificationChannel{
                components.NotificationChannel{
                    Type: components.NotificationChannelTypeInApp,
                    Enabled: true,
                },
                components.NotificationChannel{
                    Type: components.NotificationChannelTypeEmail,
                    Enabled: true,
                },
            },
            Enabled: true,
            Name: "Control Plane Global",
        },
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.EventSubscriptionResponse != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                                              | Type                                                                                                   | Required                                                                                               | Description                                                                                            |
| ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ |
| `ctx`                                                                                                  | [context.Context](https://pkg.go.dev/context#Context)                                                  | :heavy_check_mark:                                                                                     | The context to use for the request.                                                                    |
| `request`                                                                                              | [operations.UpdateEventSubscriptionRequest](../../models/operations/updateeventsubscriptionrequest.md) | :heavy_check_mark:                                                                                     | The request object to use for the request.                                                             |
| `opts`                                                                                                 | [][operations.Option](../../models/operations/option.md)                                               | :heavy_minus_sign:                                                                                     | The options for this request.                                                                          |

### Response

**[*operations.UpdateEventSubscriptionResponse](../../models/operations/updateeventsubscriptionresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## DeleteEventSubscription

Delete subscription associated with event.

### Example Usage

<!-- UsageSnippet language="go" operationID="delete-event-subscription" method="delete" path="/v1/notifications/configurations/{eventType}/subscriptions/{subscriptionId}" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"log"
)

func main() {
    ctx := context.Background()

    s := sdkkonnectgo.New(
        sdkkonnectgo.WithSecurity(components.Security{
            PersonalAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.Notifications.DeleteEventSubscription(ctx, "invoice-ready", "<id>")
    if err != nil {
        log.Fatal(err)
    }
    if res != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                | Type                                                     | Required                                                 | Description                                              | Example                                                  |
| -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- |
| `ctx`                                                    | [context.Context](https://pkg.go.dev/context#Context)    | :heavy_check_mark:                                       | The context to use for the request.                      |                                                          |
| `eventType`                                              | `string`                                                 | :heavy_check_mark:                                       | Formatted string ID of the notification event.           | invoice-ready                                            |
| `subscriptionID`                                         | `string`                                                 | :heavy_check_mark:                                       | Subscription ID of the user configuration.               |                                                          |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |                                                          |

### Response

**[*operations.DeleteEventSubscriptionResponse](../../models/operations/deleteeventsubscriptionresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## ListNotifications

List available notifications.

### Example Usage

<!-- UsageSnippet language="go" operationID="list-notifications" method="get" path="/v1/notifications/inbox" example="Notifications List" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"github.com/Kong/sdk-konnect-go/models/operations"
	"log"
)

func main() {
    ctx := context.Background()

    s := sdkkonnectgo.New(
        sdkkonnectgo.WithSecurity(components.Security{
            PersonalAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.Notifications.ListNotifications(ctx, operations.ListNotificationsRequest{
        PageBefore: sdkkonnectgo.Pointer("ewogICJpZCI6ICJoZWxsbyB3b3JsZCIKfQ"),
        PageAfter: sdkkonnectgo.Pointer("ewogICJpZCI6ICJoZWxsbyB3b3JsZCIKfQ"),
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.NotificationListResponse != nil {
        switch res.NotificationListResponse.Meta.Type {
            case components.ListCursorMetaTypeCursorMeta:
                // res.NotificationListResponse.Meta.CursorMeta is populated
            case components.ListCursorMetaTypeListCursorMeta2:
                // res.NotificationListResponse.Meta.ListCursorMeta2 is populated
        }

    }
}
```

### Parameters

| Parameter                                                                                  | Type                                                                                       | Required                                                                                   | Description                                                                                |
| ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ |
| `ctx`                                                                                      | [context.Context](https://pkg.go.dev/context#Context)                                      | :heavy_check_mark:                                                                         | The context to use for the request.                                                        |
| `request`                                                                                  | [operations.ListNotificationsRequest](../../models/operations/listnotificationsrequest.md) | :heavy_check_mark:                                                                         | The request object to use for the request.                                                 |
| `opts`                                                                                     | [][operations.Option](../../models/operations/option.md)                                   | :heavy_minus_sign:                                                                         | The options for this request.                                                              |

### Response

**[*operations.ListNotificationsResponse](../../models/operations/listnotificationsresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## GetNotificationDetails

Get notification details.

### Example Usage

<!-- UsageSnippet language="go" operationID="get-notification-details" method="get" path="/v1/notifications/inbox/{notificationId}" example="Notification" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"log"
)

func main() {
    ctx := context.Background()

    s := sdkkonnectgo.New(
        sdkkonnectgo.WithSecurity(components.Security{
            PersonalAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.Notifications.GetNotificationDetails(ctx, "<id>")
    if err != nil {
        log.Fatal(err)
    }
    if res.Notification != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                | Type                                                     | Required                                                 | Description                                              |
| -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- |
| `ctx`                                                    | [context.Context](https://pkg.go.dev/context#Context)    | :heavy_check_mark:                                       | The context to use for the request.                      |
| `notificationID`                                         | `string`                                                 | :heavy_check_mark:                                       | ID of the notification.                                  |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |

### Response

**[*operations.GetNotificationDetailsResponse](../../models/operations/getnotificationdetailsresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## UpdateNotification

Update notification.

### Example Usage: Example Request Body

<!-- UsageSnippet language="go" operationID="update-notification" method="patch" path="/v1/notifications/inbox/{notificationId}" example="Example Request Body" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"log"
)

func main() {
    ctx := context.Background()

    s := sdkkonnectgo.New(
        sdkkonnectgo.WithSecurity(components.Security{
            PersonalAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.Notifications.UpdateNotification(ctx, "<id>", &components.NotificationUpdatePayload{
        Status: components.NotificationStatusRead,
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.Notification != nil {
        // handle response
    }
}
```
### Example Usage: Notification

<!-- UsageSnippet language="go" operationID="update-notification" method="patch" path="/v1/notifications/inbox/{notificationId}" example="Notification" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"log"
)

func main() {
    ctx := context.Background()

    s := sdkkonnectgo.New(
        sdkkonnectgo.WithSecurity(components.Security{
            PersonalAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.Notifications.UpdateNotification(ctx, "<id>", nil)
    if err != nil {
        log.Fatal(err)
    }
    if res.Notification != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                                     | Type                                                                                          | Required                                                                                      | Description                                                                                   |
| --------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------- |
| `ctx`                                                                                         | [context.Context](https://pkg.go.dev/context#Context)                                         | :heavy_check_mark:                                                                            | The context to use for the request.                                                           |
| `notificationID`                                                                              | `string`                                                                                      | :heavy_check_mark:                                                                            | ID of the notification.                                                                       |
| `notificationUpdatePayload`                                                                   | [*components.NotificationUpdatePayload](../../models/components/notificationupdatepayload.md) | :heavy_minus_sign:                                                                            | Request body schema for updating notification status.                                         |
| `opts`                                                                                        | [][operations.Option](../../models/operations/option.md)                                      | :heavy_minus_sign:                                                                            | The options for this request.                                                                 |

### Response

**[*operations.UpdateNotificationResponse](../../models/operations/updatenotificationresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## DeleteNotification

Delete notification.

### Example Usage

<!-- UsageSnippet language="go" operationID="delete-notification" method="delete" path="/v1/notifications/inbox/{notificationId}" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"log"
)

func main() {
    ctx := context.Background()

    s := sdkkonnectgo.New(
        sdkkonnectgo.WithSecurity(components.Security{
            PersonalAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.Notifications.DeleteNotification(ctx, "<id>")
    if err != nil {
        log.Fatal(err)
    }
    if res != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                | Type                                                     | Required                                                 | Description                                              |
| -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- |
| `ctx`                                                    | [context.Context](https://pkg.go.dev/context#Context)    | :heavy_check_mark:                                       | The context to use for the request.                      |
| `notificationID`                                         | `string`                                                 | :heavy_check_mark:                                       | ID of the notification.                                  |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |

### Response

**[*operations.DeleteNotificationResponse](../../models/operations/deletenotificationresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## BulkNotifications

Mark a list of notifications to a status.

### Example Usage

<!-- UsageSnippet language="go" operationID="bulk-notifications" method="post" path="/v1/notifications/inbox/bulk" example="Example Request Body" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"log"
)

func main() {
    ctx := context.Background()

    s := sdkkonnectgo.New(
        sdkkonnectgo.WithSecurity(components.Security{
            PersonalAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.Notifications.BulkNotifications(ctx, &components.BulkPayload{
        Ids: []string{
            "93f8380e-7798-4566-99e3-2edf2b57d289",
            "93f8380e-7798-4566-99e3-2edf2b57d290",
        },
        Status: components.NotificationStatusRead,
    })
    if err != nil {
        log.Fatal(err)
    }
    if res != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                        | Type                                                             | Required                                                         | Description                                                      |
| ---------------------------------------------------------------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- | ---------------------------------------------------------------- |
| `ctx`                                                            | [context.Context](https://pkg.go.dev/context#Context)            | :heavy_check_mark:                                               | The context to use for the request.                              |
| `request`                                                        | [components.BulkPayload](../../models/components/bulkpayload.md) | :heavy_check_mark:                                               | The request object to use for the request.                       |
| `opts`                                                           | [][operations.Option](../../models/operations/option.md)         | :heavy_minus_sign:                                               | The options for this request.                                    |

### Response

**[*operations.BulkNotificationsResponse](../../models/operations/bulknotificationsresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |