# AIGatewaySettings

## Overview

Settings that apply to all traffic of an AI Gateway.

### Available Operations

* [GetAiGatewaySettings](#getaigatewaysettings) - Get AI Gateway Settings
* [UpdateAiGatewaySettings](#updateaigatewaysettings) - Update AI Gateway Settings
* [PatchAiGatewaySettings](#patchaigatewaysettings) - Patch AI Gateway Settings

## GetAiGatewaySettings

Returns the settings of an AI Gateway.

By default, only the settings that have been set are returned. If no settings have been set,
an empty document is returned. Use `view=effective` to return every setting, with the
default value for each setting that has not been set.


### Example Usage

<!-- UsageSnippet language="go" operationID="get-ai-gateway-settings" method="get" path="/v1/ai-gateways/{gatewayId}/settings" -->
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

    res, err := s.AIGatewaySettings.GetAiGatewaySettings(ctx, "bf138ba2-c9b1-4229-b268-04d9d8a6410b", components.AIGatewaySettingsViewStored.ToPointer())
    if err != nil {
        log.Fatal(err)
    }
    if res.AIGatewaySettings != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                                                                                                                            | Type                                                                                                                                                                                 | Required                                                                                                                                                                             | Description                                                                                                                                                                          | Example                                                                                                                                                                              |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `ctx`                                                                                                                                                                                | [context.Context](https://pkg.go.dev/context#Context)                                                                                                                                | :heavy_check_mark:                                                                                                                                                                   | The context to use for the request.                                                                                                                                                  |                                                                                                                                                                                      |
| `gatewayID`                                                                                                                                                                          | `string`                                                                                                                                                                             | :heavy_check_mark:                                                                                                                                                                   | The unique ID of the AI Gateway.                                                                                                                                                     | 5f9fd312-a987-4628-b4c5-bb4f4fddd5f7                                                                                                                                                 |
| `view`                                                                                                                                                                               | [*components.AIGatewaySettingsView](../../models/components/aigatewaysettingsview.md)                                                                                                | :heavy_minus_sign:                                                                                                                                                                   | Selects which settings are returned.<br/>- `stored`: only the settings that have been set.<br/>- `effective`: every setting, with the default value for each setting that has not been set.<br/> |                                                                                                                                                                                      |
| `opts`                                                                                                                                                                               | [][operations.Option](../../models/operations/option.md)                                                                                                                             | :heavy_minus_sign:                                                                                                                                                                   | The options for this request.                                                                                                                                                        |                                                                                                                                                                                      |

### Response

**[*operations.GetAiGatewaySettingsResponse](../../models/operations/getaigatewaysettingsresponse.md), error**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| sdkerrors.BadRequestError      | 400                            | application/problem+json       |
| sdkerrors.UnauthorizedError    | 401                            | application/problem+json       |
| sdkerrors.ForbiddenError       | 403                            | application/problem+json       |
| sdkerrors.NotFoundError        | 404                            | application/problem+json       |
| sdkerrors.TooManyRequestsError | 429                            | application/problem+json       |
| sdkerrors.SDKError             | 4XX, 5XX                       | \*/\*                          |

## UpdateAiGatewaySettings

Replaces the settings of an AI Gateway. A setting that is omitted from the request is unset
and takes its default value.


### Example Usage

<!-- UsageSnippet language="go" operationID="update-ai-gateway-settings" method="put" path="/v1/ai-gateways/{gatewayId}/settings" -->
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

    res, err := s.AIGatewaySettings.UpdateAiGatewaySettings(ctx, "bf138ba2-c9b1-4229-b268-04d9d8a6410b", components.UpdateAIGatewaySettingsRequest{
        Observability: &components.AIGatewaySettingsObservability{
            AccessLogs: &components.AIGatewaySettingsObservabilityAccessLogs{
                Enabled: sdkkonnectgo.Pointer(true),
            },
            PayloadCapture: &components.AIGatewaySettingsObservabilityPayloadCapture{
                Enabled: sdkkonnectgo.Pointer(true),
                SamplingRule: sdkkonnectgo.Pointer("consumer.username == 'support-bot'"),
            },
        },
        BudgetStatus: &components.AIGatewaySettingsBudgetStatus{
            Exposed: sdkkonnectgo.Pointer(true),
        },
        AccessPolicyEngine: &components.AIGatewaySettingsAccessPolicyEngine{
            Enabled: sdkkonnectgo.Pointer(true),
        },
        Labels: map[string]string{
            "category": "finance",
        },
        ManagedBy: map[string]string{
            "owner": "terraform",
        },
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.AIGatewaySettings != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                                              | Type                                                                                                   | Required                                                                                               | Description                                                                                            | Example                                                                                                |
| ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ |
| `ctx`                                                                                                  | [context.Context](https://pkg.go.dev/context#Context)                                                  | :heavy_check_mark:                                                                                     | The context to use for the request.                                                                    |                                                                                                        |
| `gatewayID`                                                                                            | `string`                                                                                               | :heavy_check_mark:                                                                                     | The unique ID of the AI Gateway.                                                                       | 5f9fd312-a987-4628-b4c5-bb4f4fddd5f7                                                                   |
| `updateAIGatewaySettingsRequest`                                                                       | [components.UpdateAIGatewaySettingsRequest](../../models/components/updateaigatewaysettingsrequest.md) | :heavy_check_mark:                                                                                     | N/A                                                                                                    |                                                                                                        |
| `opts`                                                                                                 | [][operations.Option](../../models/operations/option.md)                                               | :heavy_minus_sign:                                                                                     | The options for this request.                                                                          |                                                                                                        |

### Response

**[*operations.UpdateAiGatewaySettingsResponse](../../models/operations/updateaigatewaysettingsresponse.md), error**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| sdkerrors.BadRequestError      | 400                            | application/problem+json       |
| sdkerrors.UnauthorizedError    | 401                            | application/problem+json       |
| sdkerrors.ForbiddenError       | 403                            | application/problem+json       |
| sdkerrors.NotFoundError        | 404                            | application/problem+json       |
| sdkerrors.TooManyRequestsError | 429                            | application/problem+json       |
| sdkerrors.SDKError             | 4XX, 5XX                       | \*/\*                          |

## PatchAiGatewaySettings

Partially updates the settings of an AI Gateway. Each top-level property included in the
request body replaces the stored value in full. Top-level properties that are omitted keep
their stored value. Set a property to `null` to unset it.


### Example Usage

<!-- UsageSnippet language="go" operationID="patch-ai-gateway-settings" method="patch" path="/v1/ai-gateways/{gatewayId}/settings" -->
```go
package main

import (
	"github.com/Kong/sdk-konnect-go/optionalnullable"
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

    res, err := s.AIGatewaySettings.PatchAiGatewaySettings(ctx, "bf138ba2-c9b1-4229-b268-04d9d8a6410b", components.PatchAIGatewaySettingsRequest{
        Observability: optionalnullable.From(&components.AIGatewaySettingsObservability{
            AccessLogs: &components.AIGatewaySettingsObservabilityAccessLogs{
                Enabled: sdkkonnectgo.Pointer(true),
            },
            PayloadCapture: &components.AIGatewaySettingsObservabilityPayloadCapture{
                Enabled: sdkkonnectgo.Pointer(true),
                SamplingRule: sdkkonnectgo.Pointer("consumer.username == 'support-bot'"),
            },
        }),
        BudgetStatus: optionalnullable.From(&components.AIGatewaySettingsBudgetStatus{
            Exposed: sdkkonnectgo.Pointer(true),
        }),
        AccessPolicyEngine: optionalnullable.From(&components.AIGatewaySettingsAccessPolicyEngine{
            Enabled: sdkkonnectgo.Pointer(true),
        }),
        Labels: map[string]string{
            "category": "finance",
        },
        ManagedBy: map[string]string{
            "owner": "terraform",
        },
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.AIGatewaySettings != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                                            | Type                                                                                                 | Required                                                                                             | Description                                                                                          | Example                                                                                              |
| ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| `ctx`                                                                                                | [context.Context](https://pkg.go.dev/context#Context)                                                | :heavy_check_mark:                                                                                   | The context to use for the request.                                                                  |                                                                                                      |
| `gatewayID`                                                                                          | `string`                                                                                             | :heavy_check_mark:                                                                                   | The unique ID of the AI Gateway.                                                                     | 5f9fd312-a987-4628-b4c5-bb4f4fddd5f7                                                                 |
| `patchAIGatewaySettingsRequest`                                                                      | [components.PatchAIGatewaySettingsRequest](../../models/components/patchaigatewaysettingsrequest.md) | :heavy_check_mark:                                                                                   | N/A                                                                                                  |                                                                                                      |
| `opts`                                                                                               | [][operations.Option](../../models/operations/option.md)                                             | :heavy_minus_sign:                                                                                   | The options for this request.                                                                        |                                                                                                      |

### Response

**[*operations.PatchAiGatewaySettingsResponse](../../models/operations/patchaigatewaysettingsresponse.md), error**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| sdkerrors.BadRequestError      | 400                            | application/problem+json       |
| sdkerrors.UnauthorizedError    | 401                            | application/problem+json       |
| sdkerrors.ForbiddenError       | 403                            | application/problem+json       |
| sdkerrors.NotFoundError        | 404                            | application/problem+json       |
| sdkerrors.TooManyRequestsError | 429                            | application/problem+json       |
| sdkerrors.SDKError             | 4XX, 5XX                       | \*/\*                          |