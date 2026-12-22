# EnforcementPlugins

## Overview

The enforcement plugin makes an AI Gateway refuse the requests of enforced budgets that have reached their limits. These operations turn blocking on and off per AI Gateway, and list the installations.

### Available Operations

* [GetCostEnforcementPlugin](#getcostenforcementplugin) - Get an AI Gateway's enforcement plugin
* [UpsertCostEnforcementPlugin](#upsertcostenforcementplugin) - Turn on budget blocking for an AI Gateway
* [DeleteCostEnforcementPlugin](#deletecostenforcementplugin) - Turn off budget blocking for an AI Gateway
* [ListCostEnforcementPlugins](#listcostenforcementplugins) - List enforcement plugin installations

## GetCostEnforcementPlugin

Returns the enforcement plugin installed on an AI Gateway: its version, the newest version, and whether the gateway holds the organization's current blocking rules. If blocking isn't turned on for the gateway, or the identifier isn't a valid ID, the request fails with `404`.

### Example Usage

<!-- UsageSnippet language="go" operationID="get-cost-enforcement-plugin" method="get" path="/v1/ai-cost-management/ai-gateways/{gatewayId}/enforcement-plugin" -->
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

    res, err := s.EnforcementPlugins.GetCostEnforcementPlugin(ctx, "d1741c9c-ddab-4174-b1ca-081c678ebc28")
    if err != nil {
        log.Fatal(err)
    }
    if res.AICostEnforcementPlugin != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                | Type                                                     | Required                                                 | Description                                              |
| -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- |
| `ctx`                                                    | [context.Context](https://pkg.go.dev/context#Context)    | :heavy_check_mark:                                       | The context to use for the request.                      |
| `gatewayID`                                              | `string`                                                 | :heavy_check_mark:                                       | The ID of the AI Gateway.                                |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |

### Response

**[*operations.GetCostEnforcementPluginResponse](../../models/operations/getcostenforcementpluginresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## UpsertCostEnforcementPlugin

Installs the latest enforcement plugin version on an AI Gateway, or reinstalls it, and returns the installation. While it is installed, the gateway answers `429` to the requests of callers whose enforced budgets have reached their limits. The request has no body.

- The plugin becomes a streaming custom policy named `ai-cost-budget-blocker` and a global policy that turns it on. The request creates or updates both through the AI Gateway API with the caller's credentials. The caller therefore needs the AI Gateways Admin role on the gateway. Turning blocking on copies the organization's budget rules to the gateway, so the caller also needs permission to edit budgets, which the AI Cost Management Admin role carries.
- Blocking uses the attribution plugin's tags, so the request first makes sure that the gateway has a version of that plugin that publishes them. A gateway without the attribution plugin gets it with no integrations, header mappings, prefixes, operator tags, or group patterns. An older version is updated and keeps its configuration. If the AI Gateway API then refuses or fails the enforcement plugin's write, the attribution plugin stays as this step left it. Its installation shows that result. The attribution plugin can't be removed while blocking is turned on.
- The enforcement plugin starts with the organization's current blocking rules, and AI Cost Management keeps them up to date from then on. The plugin's `sync_status` shows whether the gateway holds the current rules.
- Every request installs the latest version, so repeating the request updates an outdated installation.
- The plugin runs only on data planes that run AI Gateway 2.3 or later with `KONG_CUSTOM_PLUGIN_STREAMING_ENABLED=on`. If the gateway doesn't have the plugin yet, the request checks each data plane that the AI Gateway API lists. If one reports streaming off, or doesn't report the setting, the request fails with `409` and changes nothing. The response names those data planes. The API lists a data plane for 5 minutes after its last ping, so a data plane replaced in that time can still be named.
- If the request fails partway, repeating it finishes the installation.
- When the request starts, it checks the gateway for a custom policy or policy of this name that AI Cost Management didn't install. If it finds one, the request fails with `409` and changes nothing.
- If another change to the gateway's plugin is running, the request fails with `409` and changes nothing. A client can repeat the request once that change has finished.

### Example Usage

<!-- UsageSnippet language="go" operationID="upsert-cost-enforcement-plugin" method="put" path="/v1/ai-cost-management/ai-gateways/{gatewayId}/enforcement-plugin" -->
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

    res, err := s.EnforcementPlugins.UpsertCostEnforcementPlugin(ctx, "9fd957e2-0eac-46a9-a1a2-76e9edf7c0a2")
    if err != nil {
        log.Fatal(err)
    }
    if res.AICostEnforcementPlugin != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                | Type                                                     | Required                                                 | Description                                              |
| -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- |
| `ctx`                                                    | [context.Context](https://pkg.go.dev/context#Context)    | :heavy_check_mark:                                       | The context to use for the request.                      |
| `gatewayID`                                              | `string`                                                 | :heavy_check_mark:                                       | The ID of the AI Gateway.                                |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |

### Response

**[*operations.UpsertCostEnforcementPluginResponse](../../models/operations/upsertcostenforcementpluginresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.ConflictError     | 409                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## DeleteCostEnforcementPlugin

Removes the enforcement plugin from an AI Gateway: the global policy that turns it on, the custom policy that holds it, and the installation. The gateway stops refusing requests because of budgets.

The request removes the policies through the AI Gateway API with the caller's credentials. The caller therefore needs the AI Gateways Admin role on the gateway. A policy that is already gone counts as removed.

If blocking isn't turned on for the gateway, or the identifier isn't a valid ID, the request fails with `404`. This includes removing the plugin again. If another change to the gateway's plugin is running, the request fails with `409` and changes nothing. A client can repeat the request once that change has finished.

### Example Usage

<!-- UsageSnippet language="go" operationID="delete-cost-enforcement-plugin" method="delete" path="/v1/ai-cost-management/ai-gateways/{gatewayId}/enforcement-plugin" -->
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

    res, err := s.EnforcementPlugins.DeleteCostEnforcementPlugin(ctx, "b2f28808-0fda-46ab-a8c5-56d16dbb59ca")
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
| `gatewayID`                                              | `string`                                                 | :heavy_check_mark:                                       | The ID of the AI Gateway.                                |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |

### Response

**[*operations.DeleteCostEnforcementPluginResponse](../../models/operations/deletecostenforcementpluginresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.ConflictError     | 409                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## ListCostEnforcementPlugins

Returns a page of the enforcement plugin installations on the AI Gateways the caller may read, sorted by `gateway_id` unless the request sets `sort`. An AI Gateway that blocking isn't turned on for has no entry.

### Example Usage

<!-- UsageSnippet language="go" operationID="list-cost-enforcement-plugins" method="get" path="/v1/ai-cost-management/enforcement-plugins" -->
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

    res, err := s.EnforcementPlugins.ListCostEnforcementPlugins(ctx, operations.ListCostEnforcementPluginsRequest{})
    if err != nil {
        log.Fatal(err)
    }
    if res.Object != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                                                    | Type                                                                                                         | Required                                                                                                     | Description                                                                                                  |
| ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ |
| `ctx`                                                                                                        | [context.Context](https://pkg.go.dev/context#Context)                                                        | :heavy_check_mark:                                                                                           | The context to use for the request.                                                                          |
| `request`                                                                                                    | [operations.ListCostEnforcementPluginsRequest](../../models/operations/listcostenforcementpluginsrequest.md) | :heavy_check_mark:                                                                                           | The request object to use for the request.                                                                   |
| `opts`                                                                                                       | [][operations.Option](../../models/operations/option.md)                                                     | :heavy_minus_sign:                                                                                           | The options for this request.                                                                                |

### Response

**[*operations.ListCostEnforcementPluginsResponse](../../models/operations/listcostenforcementpluginsresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |