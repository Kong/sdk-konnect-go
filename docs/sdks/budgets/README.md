# Budgets

## Overview

Budgets set spending limits for parts of the organization's usage. These operations manage budgets and their notification rules, and read balances, firings, and notification events.

### Available Operations

* [ListCostBudgetBalances](#listcostbudgetbalances) - List budget balances
* [ListCostBudgetBlocks](#listcostbudgetblocks) - List active budget blocks
* [ListCostBudgetEvents](#listcostbudgetevents) - List budget events
* [ListCostBudgets](#listcostbudgets) - List budgets
* [CreateCostBudget](#createcostbudget) - Create a budget
* [GetCostBudget](#getcostbudget) - Get a budget
* [UpsertCostBudget](#upsertcostbudget) - Replace a budget's updatable fields
* [DeleteCostBudget](#deletecostbudget) - Delete a budget
* [GetCostBudgetBalance](#getcostbudgetbalance) - Get a budget's balance
* [GetCostNotificationRule](#getcostnotificationrule) - Get a budget's notification rule
* [UpsertCostNotificationRule](#upsertcostnotificationrule) - Create or replace a notification rule
* [DeleteCostNotificationRule](#deletecostnotificationrule) - Delete a budget's notification rule
* [ListCostNotificationRuleFirings](#listcostnotificationrulefirings) - List a notification rule's firings
* [ListCostBudgetOverrides](#listcostbudgetoverrides) - List a budget's overrides
* [CreateCostBudgetOverride](#createcostbudgetoverride) - Create a budget override
* [GetCostBudgetOverride](#getcostbudgetoverride) - Get a budget override
* [UpsertCostBudgetOverride](#upsertcostbudgetoverride) - Replace a budget override
* [UpdateCostBudgetOverride](#updatecostbudgetoverride) - Update a budget override
* [DeleteCostBudgetOverride](#deletecostbudgetoverride) - Delete a budget override
* [EndCostBudgetOverride](#endcostbudgetoverride) - End a budget override
* [ListCostNotificationEvents](#listcostnotificationevents) - List notification events
* [GetCostNotificationEvent](#getcostnotificationevent) - Get a notification event

## ListCostBudgetBalances

Returns a page of the balances of the organization's limit budgets, highest consumed share first unless the request sets `sort`. A deprecated exemption has no balance.

- A limit budget without `each` has one balance for its whole scope, with `value` set to `null`.
- A limit budget with `each` has one balance for every value of the `each` field with usage in the budget window.
- A value that an `eq` or `in` predicate on the `each` field selects has a balance even without usage.

`filter[budget.id]` narrows the list to some budgets, and `filter[scope.subject]` and `filter[scope.group]` to the balances of one entity. `budget` is a reference unless the request sends `expand=budget`, which renders the full budget. For a caller whose access covers only particular principals or groups, the list holds the balances of the budgets that the budget list shows that caller. For a budget that the caller sees only through their own derived budget, it holds that one balance, even without usage.

`evaluated_at` keeps every page on the same budget windows, unless a budget's window changes. It doesn't fix the usage: usage that arrives while a client reads the pages can change the amounts. A zero limit has no consumed share, and its balances sort as the highest share.

### Example Usage

<!-- UsageSnippet language="go" operationID="list-cost-budget-balances" method="get" path="/v1/ai-cost-management/budget-balances" -->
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

    res, err := s.Budgets.ListCostBudgetBalances(ctx, operations.ListCostBudgetBalancesRequest{})
    if err != nil {
        log.Fatal(err)
    }
    if res.Object != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                                            | Type                                                                                                 | Required                                                                                             | Description                                                                                          |
| ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| `ctx`                                                                                                | [context.Context](https://pkg.go.dev/context#Context)                                                | :heavy_check_mark:                                                                                   | The context to use for the request.                                                                  |
| `request`                                                                                            | [operations.ListCostBudgetBalancesRequest](../../models/operations/listcostbudgetbalancesrequest.md) | :heavy_check_mark:                                                                                   | The request object to use for the request.                                                           |
| `opts`                                                                                               | [][operations.Option](../../models/operations/option.md)                                             | :heavy_minus_sign:                                                                                   | The options for this request.                                                                        |

### Response

**[*operations.ListCostBudgetBalancesResponse](../../models/operations/listcostbudgetbalancesresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## ListCostBudgetBlocks

Returns a page of the organization's active budget blocks, oldest budget first unless the request sets `sort`. A block is a limit budget with `posture` `enforce` whose spend in its current budget window is at or over its limit. The service refuses no request because of a block: the list names the usage that the organization's `enforce` budgets would refuse now.

Without active overrides:

- A budget without `each` is one item, and its `filters` are the budget's scope filters.
- A budget with `each` is one item when at least one value is at or over the limit. Its `filters` end with one filter on the `each` field that selects those values.
- A budget with a zero limit is always a block. With `each`, its last filter is `exists` on the `each` field. For a budget the caller sees only through their own derived budget, it's `in` over the caller's own values.
With active overrides, a budget is a block when some of its usage reaches the limit those overrides give it, and the filter after the scope filters can be a group, also for a budget without `each`: an `and` group, or an `or` group of alternatives that each select some of the usage at or over its limit. With `each`, every alternative names values of the `each` field, by `in` over them or by `exists` with `nin` over the values it leaves out. Filters on `subject`, `group`, or `team` in an alternative select the requests of those values that an override on that field leaves at or over their limit.

`filter[budget.id]` narrows the list to some budgets. `budget` is a reference unless the request sends `expand=budget`, which renders the full budget.

The list counts each usage event once. A resent usage event alone can't put a budget on the list, even while a balance briefly counts it twice.

For a caller whose access covers only particular principals or groups, the list holds the blocks of the budgets that the budget list shows that caller. For a budget that the caller sees only through their own derived budget, spend counts only the caller's own usage, as their balance does. The last filter then names only the caller's own values, also for a zero limit. Such a caller's list reflects only their visible balances. Reading every page doesn't return an organization-wide budget or any other budget they can't see, even when it is a block. A caller that refuses requests from this list needs organization-wide access.

Each request computes the list from the usage stored at that time, so an organization-wide caller that needs every block reads every page each time.

### Example Usage

<!-- UsageSnippet language="go" operationID="list-cost-budget-blocks" method="get" path="/v1/ai-cost-management/budget-blocks" -->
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

    res, err := s.Budgets.ListCostBudgetBlocks(ctx, operations.ListCostBudgetBlocksRequest{})
    if err != nil {
        log.Fatal(err)
    }
    if res.Object != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                                        | Type                                                                                             | Required                                                                                         | Description                                                                                      |
| ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ |
| `ctx`                                                                                            | [context.Context](https://pkg.go.dev/context#Context)                                            | :heavy_check_mark:                                                                               | The context to use for the request.                                                              |
| `request`                                                                                        | [operations.ListCostBudgetBlocksRequest](../../models/operations/listcostbudgetblocksrequest.md) | :heavy_check_mark:                                                                               | The request object to use for the request.                                                       |
| `opts`                                                                                           | [][operations.Option](../../models/operations/option.md)                                         | :heavy_minus_sign:                                                                               | The options for this request.                                                                    |

### Response

**[*operations.ListCostBudgetBlocksResponse](../../models/operations/listcostbudgetblocksresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## ListCostBudgetEvents

Returns a page of the organization's budget events, newest first unless the request sets `sort`. A budget event records a change to a budget's overrides, a replacement that changed a limit budget's `limit`, `scope`, or `window`, or a firing of a budget's notification rule. `notification_event` is a reference unless the request sends `expand=notification_event`, which renders the full threshold event. Page links keep the time of the first page, so an override that starts or expires while a client reads the pages adds no event to a page already read.

Events with the same `occurred_at` are ordered by `kind`, then by `id`. The list holds no event older than one year. An override event or a `budget_updated` event is kept for one year from its own `occurred_at`, and outlives the budget or override it records. A `threshold_crossed` event disappears with its firing when the notification rule or the budget is deleted.

A `threshold_crossed` event is visible to the callers who can read its notification event, including a caller who sees the budget only as their own derived budget. An override event or a `budget_updated` event stores the budget scope it was written under, both scopes when the change moved it. A caller whose access covers only particular principals or groups reads such an event only when they can read the budget now and every stored scope lies within those principals and groups. After the budget is deleted, only callers with organization-wide access read its override and `budget_updated` events.

### Example Usage

<!-- UsageSnippet language="go" operationID="list-cost-budget-events" method="get" path="/v1/ai-cost-management/budget-events" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"github.com/Kong/sdk-konnect-go/types"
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

    res, err := s.Budgets.ListCostBudgetEvents(ctx, operations.ListCostBudgetEventsRequest{
        Filter: &components.AICostBudgetEventFilterParameters{
            OccurredAt: sdkkonnectgo.Pointer(components.CreateDateTimeFieldFilterDateTimeFieldEqualsFilter(
                components.DateTimeFieldEqualsFilter{
                    Eq: types.MustTimeFromString("2022-03-30T07:20:50Z"),
                },
            )),
        },
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.Object != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                                        | Type                                                                                             | Required                                                                                         | Description                                                                                      |
| ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ |
| `ctx`                                                                                            | [context.Context](https://pkg.go.dev/context#Context)                                            | :heavy_check_mark:                                                                               | The context to use for the request.                                                              |
| `request`                                                                                        | [operations.ListCostBudgetEventsRequest](../../models/operations/listcostbudgeteventsrequest.md) | :heavy_check_mark:                                                                               | The request object to use for the request.                                                       |
| `opts`                                                                                           | [][operations.Option](../../models/operations/option.md)                                         | :heavy_minus_sign:                                                                               | The options for this request.                                                                    |

### Response

**[*operations.ListCostBudgetEventsResponse](../../models/operations/listcostbudgeteventsresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## ListCostBudgets

Returns a page of the organization's budgets, newest first unless the request sets `sort`. Filters on `name`, `effect`, `posture`, `labels.<key>`, and `managed_by.<key>` narrow the list. Filtering and sorting by the deprecated `priority`, and filtering on `effect` for `exempt`, keep working until those fields are removed.

For a caller whose access covers only particular principals or groups, the list holds only the budgets whose scope lies within those principals and groups. It also holds each budget with `each` set to `subject` or `subject_id` whose scope covers one of the caller's principals.

### Example Usage

<!-- UsageSnippet language="go" operationID="list-cost-budgets" method="get" path="/v1/ai-cost-management/budgets" -->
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

    res, err := s.Budgets.ListCostBudgets(ctx, operations.ListCostBudgetsRequest{})
    if err != nil {
        log.Fatal(err)
    }
    if res.Object != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                              | Type                                                                                   | Required                                                                               | Description                                                                            |
| -------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------- |
| `ctx`                                                                                  | [context.Context](https://pkg.go.dev/context#Context)                                  | :heavy_check_mark:                                                                     | The context to use for the request.                                                    |
| `request`                                                                              | [operations.ListCostBudgetsRequest](../../models/operations/listcostbudgetsrequest.md) | :heavy_check_mark:                                                                     | The request object to use for the request.                                             |
| `opts`                                                                                 | [][operations.Option](../../models/operations/option.md)                               | :heavy_minus_sign:                                                                     | The options for this request.                                                          |

### Response

**[*operations.ListCostBudgetsResponse](../../models/operations/listcostbudgetsresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## CreateCostBudget

Creates a budget and returns it. The service assigns the identifier and records the caller as `created_by`.

`effect` selects the kind of budget: a limit budget takes `limit`, `window`, and `posture`, and a deprecated exemption takes `validity`. The service stores an exemption and `priority`, but blocking ignores both. A limit budget can split its limit with `scope.each`.

- If the body is invalid, the request fails with `400`.
- For a caller whose access covers only particular principals or groups, a `scope` that doesn't lie within those principals and groups fails with `400`. `invalid_parameters` names `scope`.

### Example Usage

<!-- UsageSnippet language="go" operationID="create-cost-budget" method="post" path="/v1/ai-cost-management/budgets" -->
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

    res, err := s.Budgets.CreateCostBudget(ctx, operations.CreateCreateCostBudgetRequestBodyLimit(
        components.AICostLimitBudgetInput{
            Name: "<value>",
            Scope: components.AICostLimitBudgetInputScope{
                Filters: "<value>",
            },
            Limit: components.AICostLimitBudgetInputLimit{
                Value: "<value>",
                Currency: components.AICostCurrencyUsd,
            },
            Window: components.AICostLimitBudgetInputWindow{
                Interval: "<value>",
                AnchoredAt: "<value>",
            },
        },
    ))
    if err != nil {
        log.Fatal(err)
    }
    if res.AICostBudget != nil {
        switch res.AICostBudget.Type {
            case components.AICostBudgetTypeLimit:
                // res.AICostBudget.AICostLimitBudget is populated
            case components.AICostBudgetTypeExempt:
                // res.AICostBudget.AICostExemptBudget is populated
        }

    }
}
```

### Parameters

| Parameter                                                                                        | Type                                                                                             | Required                                                                                         | Description                                                                                      |
| ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ |
| `ctx`                                                                                            | [context.Context](https://pkg.go.dev/context#Context)                                            | :heavy_check_mark:                                                                               | The context to use for the request.                                                              |
| `request`                                                                                        | [operations.CreateCostBudgetRequestBody](../../models/operations/createcostbudgetrequestbody.md) | :heavy_check_mark:                                                                               | The request object to use for the request.                                                       |
| `opts`                                                                                           | [][operations.Option](../../models/operations/option.md)                                         | :heavy_minus_sign:                                                                               | The options for this request.                                                                    |

### Response

**[*operations.CreateCostBudgetResponse](../../models/operations/createcostbudgetresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## GetCostBudget

Returns one of the organization's budgets. If the organization has no budget with this identifier that the caller can see, or the identifier isn't a valid UUID, the request fails with `404`.

### Example Usage

<!-- UsageSnippet language="go" operationID="get-cost-budget" method="get" path="/v1/ai-cost-management/budgets/{budgetId}" -->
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

    res, err := s.Budgets.GetCostBudget(ctx, "bcf6e5b6-0072-497e-b048-c7ef21426f0c")
    if err != nil {
        log.Fatal(err)
    }
    if res.AICostBudget != nil {
        switch res.AICostBudget.Type {
            case components.AICostBudgetTypeLimit:
                // res.AICostBudget.AICostLimitBudget is populated
            case components.AICostBudgetTypeExempt:
                // res.AICostBudget.AICostExemptBudget is populated
        }

    }
}
```

### Parameters

| Parameter                                                | Type                                                     | Required                                                 | Description                                              |
| -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- |
| `ctx`                                                    | [context.Context](https://pkg.go.dev/context#Context)    | :heavy_check_mark:                                       | The context to use for the request.                      |
| `budgetID`                                               | `string`                                                 | :heavy_check_mark:                                       | The `id` of the budget.                                  |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |

### Response

**[*operations.GetCostBudgetResponse](../../models/operations/getcostbudgetresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## UpsertCostBudget

Replaces a budget's `name`, `labels`, `priority`, and `scope`, with `limit`, `window`, and `posture` on a limit budget or `validity` on a deprecated exemption. Returns the result. The request carries the full budget. The budget keeps its identifier, notification rule, and recorded firings.

- An omitted `labels`, `managed_by`, `priority`, or `posture` resets to its default.
- `effect` can't change. A request that changes it fails with `400` naming `effect`.
- A changed `limit`, `scope`, or `window` applies to the whole current budget window.
- Removing `scope.each` while the notification rule's message uses `{{entity.field}}` or `{{entity.value}}` fails with `400` naming `scope.each`. It succeeds once the message no longer uses them.
- A `scope` that leaves the notification rule with a recipient it can't have fails with `400` naming `scope`. If the budget is no longer for a person or a team, its rule can't have either recipient on. If it became a team's budget, the rule can't have `recipients.subject` on. The request succeeds once the rule has that recipient off. Moving a budget from one person to another, or from one team to another, succeeds.
- Every replacement evaluates the budget's notification rule against the stored budget. A threshold that spend in the current budget window has reached fires at once, unless it already fired for that window and limit. A changed limit, or a changed window that moves the current window's start, therefore lets the thresholds fire again. A changed scope doesn't, but a changed `each` can fire thresholds for derived budgets new to the window. The service stores the budget before it evaluates the rule, so if the evaluation fails, retrying the same request completes it.
- A caller whose access covers only particular principals or groups can replace a budget that lies within its groups alone. It can also replace one within its principals and groups that it created. Replacing any other budget it can see fails with `403`. The replacement's `scope` must keep the budget replaceable by the caller, or the request fails with `400` naming `scope`.
- The service assigns identifiers, so the request never creates a budget. If the organization has no budget with this identifier that the caller can see, or the identifier isn't a valid UUID, the request fails with `404`.

### Example Usage

<!-- UsageSnippet language="go" operationID="upsert-cost-budget" method="put" path="/v1/ai-cost-management/budgets/{budgetId}" -->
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

    res, err := s.Budgets.UpsertCostBudget(ctx, "0109b403-2dad-489a-86ce-cf99101a53c5", operations.CreateUpsertCostBudgetRequestBodyLimit(
        components.AICostLimitBudgetInput{
            Name: "<value>",
            Scope: components.AICostLimitBudgetInputScope{
                Filters: "<value>",
            },
            Limit: components.AICostLimitBudgetInputLimit{
                Value: "<value>",
                Currency: components.AICostCurrencyUsd,
            },
            Window: components.AICostLimitBudgetInputWindow{
                Interval: "<value>",
                AnchoredAt: "<value>",
            },
        },
    ))
    if err != nil {
        log.Fatal(err)
    }
    if res.AICostBudget != nil {
        switch res.AICostBudget.Type {
            case components.AICostBudgetTypeLimit:
                // res.AICostBudget.AICostLimitBudget is populated
            case components.AICostBudgetTypeExempt:
                // res.AICostBudget.AICostExemptBudget is populated
        }

    }
}
```

### Parameters

| Parameter                                                                                        | Type                                                                                             | Required                                                                                         | Description                                                                                      |
| ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ |
| `ctx`                                                                                            | [context.Context](https://pkg.go.dev/context#Context)                                            | :heavy_check_mark:                                                                               | The context to use for the request.                                                              |
| `budgetID`                                                                                       | `string`                                                                                         | :heavy_check_mark:                                                                               | The `id` of the budget.                                                                          |
| `requestBody`                                                                                    | [operations.UpsertCostBudgetRequestBody](../../models/operations/upsertcostbudgetrequestbody.md) | :heavy_check_mark:                                                                               | N/A                                                                                              |
| `opts`                                                                                           | [][operations.Option](../../models/operations/option.md)                                         | :heavy_minus_sign:                                                                               | The options for this request.                                                                    |

### Response

**[*operations.UpsertCostBudgetResponse](../../models/operations/upsertcostbudgetresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## DeleteCostBudget

Deletes a budget, with its notification rule and the rule's firings and deliveries. Deleting the same budget again fails with `404`.

A caller whose access covers only particular principals or groups can delete a budget that lies within its groups alone. It can also delete one within its principals and groups that it created. Deleting any other budget it can see fails with `403`. If the organization has no budget with this identifier that the caller can see, or the identifier isn't a valid UUID, the request fails with `404`.

### Example Usage

<!-- UsageSnippet language="go" operationID="delete-cost-budget" method="delete" path="/v1/ai-cost-management/budgets/{budgetId}" -->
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

    res, err := s.Budgets.DeleteCostBudget(ctx, "1102ce41-b0b3-47e8-80b0-9d42763834cf")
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
| `budgetID`                                               | `string`                                                 | :heavy_check_mark:                                       | The `id` of the budget.                                  |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |

### Response

**[*operations.DeleteCostBudgetResponse](../../models/operations/deletecostbudgetresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## GetCostBudgetBalance

Returns a limit budget's spend, remaining amount, and projected spend in the budget window that contains `evaluated_at`. `derived` adds the balances of the derived budgets with the highest spend.

A caller who sees only their own derived budget reads that one. Its amounts count that caller's usage alone, and `derived` holds the caller's value, or is empty without usage in the budget window.

The amounts count the usage stored when the request runs. `latest_record_at` shows when the newest counted usage reached the service. Only a limit budget has a balance, so if the budget is a deprecated exemption, the request fails with `400`. If the organization has no budget with this identifier that the caller can see, or the identifier isn't a valid UUID, the request fails with `404`.

### Example Usage

<!-- UsageSnippet language="go" operationID="get-cost-budget-balance" method="get" path="/v1/ai-cost-management/budgets/{budgetId}/balance" -->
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

    res, err := s.Budgets.GetCostBudgetBalance(ctx, operations.GetCostBudgetBalanceRequest{
        BudgetID: "439bea69-b34c-4ad4-8ab8-2d7f48646fa4",
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.Object != nil {
        switch res.Object.Effective.Type {
            case operations.EffectiveTypeAICostBudgetEffective:
                // res.Object.Effective.AICostBudgetEffective is populated
            case operations.EffectiveTypeStr:
                // res.Object.Effective.Str is populated
        }

    }
}
```

### Parameters

| Parameter                                                                                        | Type                                                                                             | Required                                                                                         | Description                                                                                      |
| ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------ |
| `ctx`                                                                                            | [context.Context](https://pkg.go.dev/context#Context)                                            | :heavy_check_mark:                                                                               | The context to use for the request.                                                              |
| `request`                                                                                        | [operations.GetCostBudgetBalanceRequest](../../models/operations/getcostbudgetbalancerequest.md) | :heavy_check_mark:                                                                               | The request object to use for the request.                                                       |
| `opts`                                                                                           | [][operations.Option](../../models/operations/option.md)                                         | :heavy_minus_sign:                                                                               | The options for this request.                                                                    |

### Response

**[*operations.GetCostBudgetBalanceResponse](../../models/operations/getcostbudgetbalanceresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## GetCostNotificationRule

Returns a limit budget's notification rule, with its actions and the wording of its messages. Each action has the thresholds at which it alerts and the channels and recipients that receive its alerts. A budget has at most one rule.

The request fails with `404` in these cases:

- The budget has no rule.
- The organization has no budget with this identifier that the caller can see.
- The identifier isn't a valid UUID.

An exemption has no rule, so if the budget is an exemption, the request fails with `400`.

### Example Usage

<!-- UsageSnippet language="go" operationID="get-cost-notification-rule" method="get" path="/v1/ai-cost-management/budgets/{budgetId}/notification-rule" -->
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

    res, err := s.Budgets.GetCostNotificationRule(ctx, "96073acc-35ba-4b16-b806-5d6bbefdb11d")
    if err != nil {
        log.Fatal(err)
    }
    if res.AICostNotificationRule != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                | Type                                                     | Required                                                 | Description                                              |
| -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- |
| `ctx`                                                    | [context.Context](https://pkg.go.dev/context#Context)    | :heavy_check_mark:                                       | The context to use for the request.                      |
| `budgetID`                                               | `string`                                                 | :heavy_check_mark:                                       | The `id` of the budget.                                  |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |

### Response

**[*operations.GetCostNotificationRuleResponse](../../models/operations/getcostnotificationruleresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## UpsertCostNotificationRule

Creates a limit budget's notification rule, or replaces its actions and `message`, and returns the rule. The response status is `201` when the request creates the rule and `200` when it replaces one.

- A rule has one or more actions, each with its own thresholds, channels, and recipients. A request sends them in `actions`, or sends one action as `thresholds` with the optional `channels` and `recipients`. A request with `actions` and any of those three fails with `400`, and `invalid_parameters` names `actions`.
- An action sends only the highest of its thresholds crossed so far. When spend crosses thresholds of several actions at once, each of those actions sends its own alert.
- The service evaluates the rule at once, so a threshold that spend in the current budget window has already reached fires right away. A threshold already recorded for this budget window, derived budget, and limit doesn't fire again. The evaluation runs after the rule is stored, so if it fails, retrying the same request completes it.
- Omitting `message` or sending `null` restores the built-in wording. An omitted `managed_by` resets to `{}`, and an omitted `recipients` turns both recipients off.
- Removing a threshold, channel, recipient, or action keeps the firings and deliveries already recorded, and pending deliveries are still sent.
- If `recipients` turns on a recipient that the budget's scope can't have, the request fails with `400`. `invalid_parameters` names `recipients.subject` or `recipients.team_manager` with the rule `dependent_fields` and `dependents: ["scope"]`. `subject` needs a budget for a person, and `team_manager` needs a budget for a person or a team. A member of an action is named by the action's position, such as `actions[1].recipients.subject`.
- Until alert recipients are enabled for the organization, a request can't turn on a recipient that no action of the stored rule has on. Such a request fails with `400` naming that field. A request that keeps a stored recipient, moves it to another action, changes its `levels`, or turns it off succeeds. Until then a request with several actions also fails with `400` naming `actions`, unless the stored rule has several.
- If a listed channel doesn't exist in the organization, the request fails with `400`. `invalid_parameters` names `channels[i].id`, or `actions[i].channels[j].id` for a channel of an action, with the rule `missing_reference`.
- If `message` has an unknown placeholder or a `{{` without a closing `}}`, the request fails with `400`. It fails the same way when `message` uses `{{entity.field}}` or `{{entity.value}}` on a budget without `each`.
- If the budget is an exemption, the request fails with `400`. If the organization has no budget with this identifier that the caller can see, or the identifier isn't a valid UUID, the request fails with `404`.

### Example Usage

<!-- UsageSnippet language="go" operationID="upsert-cost-notification-rule" method="put" path="/v1/ai-cost-management/budgets/{budgetId}/notification-rule" -->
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

    res, err := s.Budgets.UpsertCostNotificationRule(ctx, "b6423463-cf85-4ad1-a987-ef1ddbb33771", operations.UpsertCostNotificationRuleRequestBody{
        ManagedBy: map[string]string{
            "owner": "terraform",
        },
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.AICostNotificationRule != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                                                            | Type                                                                                                                 | Required                                                                                                             | Description                                                                                                          |
| -------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| `ctx`                                                                                                                | [context.Context](https://pkg.go.dev/context#Context)                                                                | :heavy_check_mark:                                                                                                   | The context to use for the request.                                                                                  |
| `budgetID`                                                                                                           | `string`                                                                                                             | :heavy_check_mark:                                                                                                   | The `id` of the budget.                                                                                              |
| `requestBody`                                                                                                        | [operations.UpsertCostNotificationRuleRequestBody](../../models/operations/upsertcostnotificationrulerequestbody.md) | :heavy_check_mark:                                                                                                   | N/A                                                                                                                  |
| `opts`                                                                                                               | [][operations.Option](../../models/operations/option.md)                                                             | :heavy_minus_sign:                                                                                                   | The options for this request.                                                                                        |

### Response

**[*operations.UpsertCostNotificationRuleResponse](../../models/operations/upsertcostnotificationruleresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## DeleteCostNotificationRule

Deletes a budget's notification rule, with its firings and their deliveries. The budget stays. Deleting the rule again fails with `404`.

The request fails with `404` in these cases:

- The budget has no rule.
- The organization has no budget with this identifier that the caller can see.
- The identifier isn't a valid UUID.

If the budget is an exemption, the request fails with `400`.

### Example Usage

<!-- UsageSnippet language="go" operationID="delete-cost-notification-rule" method="delete" path="/v1/ai-cost-management/budgets/{budgetId}/notification-rule" -->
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

    res, err := s.Budgets.DeleteCostNotificationRule(ctx, "8210798d-ff4a-4ae5-baa4-bd19c4b35460")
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
| `budgetID`                                               | `string`                                                 | :heavy_check_mark:                                       | The `id` of the budget.                                  |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |

### Response

**[*operations.DeleteCostNotificationRuleResponse](../../models/operations/deletecostnotificationruleresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## ListCostNotificationRuleFirings

Returns a page of the firings of a budget's notification rule, newest first unless the request sets `sort`. A firing is a threshold crossing that the rule recorded. It has the fields of a threshold event, except that `budget` holds only the budget's `id` and there's no `kind`. Firings are kept for as long as the rule exists.

A caller who sees only their own derived budget reads only that derived budget's firings, and none on a budget with `each` set to `subject_id`.

The request fails with `404` in these cases:

- The budget has no rule.
- The organization has no budget with this identifier that the caller can see.
- The identifier isn't a valid UUID.

If the budget is an exemption, the request fails with `400`.

### Example Usage

<!-- UsageSnippet language="go" operationID="list-cost-notification-rule-firings" method="get" path="/v1/ai-cost-management/budgets/{budgetId}/notification-rule/firings" -->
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

    res, err := s.Budgets.ListCostNotificationRuleFirings(ctx, operations.ListCostNotificationRuleFiringsRequest{
        BudgetID: "1df9f9a4-c0f5-4585-a450-290de66b4ca1",
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.Object != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                                                              | Type                                                                                                                   | Required                                                                                                               | Description                                                                                                            |
| ---------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- |
| `ctx`                                                                                                                  | [context.Context](https://pkg.go.dev/context#Context)                                                                  | :heavy_check_mark:                                                                                                     | The context to use for the request.                                                                                    |
| `request`                                                                                                              | [operations.ListCostNotificationRuleFiringsRequest](../../models/operations/listcostnotificationrulefiringsrequest.md) | :heavy_check_mark:                                                                                                     | The request object to use for the request.                                                                             |
| `opts`                                                                                                                 | [][operations.Option](../../models/operations/option.md)                                                               | :heavy_minus_sign:                                                                                                     | The options for this request.                                                                                          |

### Response

**[*operations.ListCostNotificationRuleFiringsResponse](../../models/operations/listcostnotificationrulefiringsresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## ListCostBudgetOverrides

Returns a page of a limit budget's overrides, newest first unless the request sets `sort`. The list includes ended and cancelled overrides, and `filter[state]` narrows it. Page links keep the time of the first page, so an override whose `state` changes while a client reads the pages doesn't move between them.

Whoever can read the budget reads its active and scheduled overrides. For a caller whose access covers only particular principals or groups, the list holds an ended or cancelled override only when the budget scope it was written under also lies within those principals and groups. A caller who sees the budget only as their own derived budget reads no overrides.

If the budget is an exemption, the request fails with `400`, and `invalid_parameters` names `budgetId`. If the organization has no budget with this identifier that the caller can see, or the identifier isn't a valid UUID, the request fails with `404`.

### Example Usage

<!-- UsageSnippet language="go" operationID="list-cost-budget-overrides" method="get" path="/v1/ai-cost-management/budgets/{budgetId}/overrides" -->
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

    res, err := s.Budgets.ListCostBudgetOverrides(ctx, operations.ListCostBudgetOverridesRequest{
        BudgetID: "f3f3615d-38bf-4bd4-bec4-329ae90342c6",
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.Object != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                                              | Type                                                                                                   | Required                                                                                               | Description                                                                                            |
| ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------ |
| `ctx`                                                                                                  | [context.Context](https://pkg.go.dev/context#Context)                                                  | :heavy_check_mark:                                                                                     | The context to use for the request.                                                                    |
| `request`                                                                                              | [operations.ListCostBudgetOverridesRequest](../../models/operations/listcostbudgetoverridesrequest.md) | :heavy_check_mark:                                                                                     | The request object to use for the request.                                                             |
| `opts`                                                                                                 | [][operations.Option](../../models/operations/option.md)                                               | :heavy_minus_sign:                                                                                     | The options for this request.                                                                          |

### Response

**[*operations.ListCostBudgetOverridesResponse](../../models/operations/listcostbudgetoverridesresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## CreateCostBudgetOverride

Creates an override on a limit budget and returns it. Each accepted request saves a new override, so two equal requests save two, and two additions both apply.

- `effect` selects the money field: `amount` for `add`, `limit` for `set`, and none for `unlimited`. A missing money field, or one the effect excludes, even as `null`, fails with `400` naming it.
- An omitted `validity.starts_at` starts the override at the server's write time, and a future one schedules it. A `starts_at` earlier than the write time, or an `ends_at` that isn't later than both the start and the write time, fails with `400`.
- A `budget` or `budget_id` member, or a read-only member such as `state` or `cancelled_at`, fails with `400`.
- `scope.filters` that no request the budget counts can match fail with `400` naming `scope.filters`, such as a subject the budget's scope never counts, or groups or teams it excludes. A request can have several groups and teams, so an override on one the budget doesn't name is accepted.
- The write records an `override_created` budget event with the caller and `reason`.
- Only overrides for everyone, and those that name a field other than the one the budget is split by, count toward a budget's limits: at most 100 active and scheduled overrides, and at most 300 references in their `scope.filters`. On a pooled budget that is every override. Every override counts toward the organization's limits on its overrides and on what its gateways have to know of them. The budget's enforcement rule must still fit one policy set. A create that would pass one of these limits, or outgrow the rule, fails with `403` and the `quota-exceeded` problem, whose `detail` names the limit. Nothing is saved.
- After the write is stored, the service evaluates the budget's notification rule for the current budget window, so a threshold that spend reaches under the changed limit fires at once. If that evaluation fails, the request still succeeds, and the threshold fires at the next evaluation after a usage event.
- If the budget is an exemption, the request fails with `400`, and `invalid_parameters` names `budgetId`. If the caller can read the budget but can't replace it, the request fails with `403`. If the organization has no budget with this identifier that the caller can see, or the identifier isn't a valid UUID, the request fails with `404`.

### Example Usage

<!-- UsageSnippet language="go" operationID="create-cost-budget-override" method="post" path="/v1/ai-cost-management/budgets/{budgetId}/overrides" -->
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

    res, err := s.Budgets.CreateCostBudgetOverride(ctx, "9ae60bdc-2821-4480-b8a7-94beb033fb11", operations.CreateCreateCostBudgetOverrideRequestBodySet(
        components.AICostSetBudgetOverrideInput{
            Limit: components.AICostSetBudgetOverrideInputLimit{
                Value: "<value>",
                Currency: components.AICostCurrencyUsd,
            },
            Scope: components.AICostSetBudgetOverrideInputScope{
                Filters: []components.AICostBudgetOverrideScopePredicate{},
            },
            Validity: components.AICostBudgetOverrideValidityInput{
                EndsAt: sdkkonnectgo.Pointer("<value>"),
            },
            Reason: "<value>",
        },
    ))
    if err != nil {
        log.Fatal(err)
    }
    if res.AICostBudgetOverride != nil {
        switch res.AICostBudgetOverride.Type {
            case components.AICostBudgetOverrideTypeAdd:
                // res.AICostBudgetOverride.AICostAddBudgetOverride is populated
            case components.AICostBudgetOverrideTypeSet:
                // res.AICostBudgetOverride.AICostSetBudgetOverride is populated
            case components.AICostBudgetOverrideTypeUnlimited:
                // res.AICostBudgetOverride.AICostUnlimitedBudgetOverride is populated
        }

    }
}
```

### Parameters

| Parameter                                                                                                        | Type                                                                                                             | Required                                                                                                         | Description                                                                                                      |
| ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- |
| `ctx`                                                                                                            | [context.Context](https://pkg.go.dev/context#Context)                                                            | :heavy_check_mark:                                                                                               | The context to use for the request.                                                                              |
| `budgetID`                                                                                                       | `string`                                                                                                         | :heavy_check_mark:                                                                                               | The `id` of the budget.                                                                                          |
| `requestBody`                                                                                                    | [operations.CreateCostBudgetOverrideRequestBody](../../models/operations/createcostbudgetoverriderequestbody.md) | :heavy_check_mark:                                                                                               | N/A                                                                                                              |
| `opts`                                                                                                           | [][operations.Option](../../models/operations/option.md)                                                         | :heavy_minus_sign:                                                                                               | The options for this request.                                                                                    |

### Response

**[*operations.CreateCostBudgetOverrideResponse](../../models/operations/createcostbudgetoverrideresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## GetCostBudgetOverride

Returns one of a limit budget's overrides, in any state.

Whoever can read the budget reads its active and scheduled overrides. A caller whose access covers only particular principals or groups reads an ended or cancelled override only when the budget scope it was written under also lies within those principals and groups.

If the budget is an exemption, the request fails with `400`, and `invalid_parameters` names `budgetId`. If the organization has no override with this identifier on a budget the caller can see, or either identifier isn't a valid UUID, the request fails with `404`.

### Example Usage

<!-- UsageSnippet language="go" operationID="get-cost-budget-override" method="get" path="/v1/ai-cost-management/budgets/{budgetId}/overrides/{overrideId}" -->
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

    res, err := s.Budgets.GetCostBudgetOverride(ctx, "dda2e5b6-a738-4625-bae6-fd37bdfcb665", "394abf17-906a-4666-939e-104ec0266ff7")
    if err != nil {
        log.Fatal(err)
    }
    if res.AICostBudgetOverride != nil {
        switch res.AICostBudgetOverride.Type {
            case components.AICostBudgetOverrideTypeAdd:
                // res.AICostBudgetOverride.AICostAddBudgetOverride is populated
            case components.AICostBudgetOverrideTypeSet:
                // res.AICostBudgetOverride.AICostSetBudgetOverride is populated
            case components.AICostBudgetOverrideTypeUnlimited:
                // res.AICostBudgetOverride.AICostUnlimitedBudgetOverride is populated
        }

    }
}
```

### Parameters

| Parameter                                                | Type                                                     | Required                                                 | Description                                              |
| -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- |
| `ctx`                                                    | [context.Context](https://pkg.go.dev/context#Context)    | :heavy_check_mark:                                       | The context to use for the request.                      |
| `budgetID`                                               | `string`                                                 | :heavy_check_mark:                                       | The `id` of the budget.                                  |
| `overrideID`                                             | `string`                                                 | :heavy_check_mark:                                       | The `id` of the override.                                |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |

### Response

**[*operations.GetCostBudgetOverrideResponse](../../models/operations/getcostbudgetoverrideresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## UpsertCostBudgetOverride

Replaces a scheduled or active override whole and returns it. The request applies to the override as it's stored at the write, so it also replaces a change made since the caller read it.

- The body takes the same members as a create. An omitted `labels` or `managed_by` resets to `{}`.
- An omitted `validity.starts_at` keeps the stored start. A start that has passed can't change, though the request may send it again. A changed `ends_at` must be later than the write time.
- A changed amount on an active override applies from the write, and counts the whole window's spend.
- A changed `scope.filters` that no request the budget counts can match fails with `400`, as on a create.
- A write that changes the override records an `override_updated` budget event with the caller, `reason`, and both sides of the change. A write that changes nothing records no event.
- Only overrides for everyone, and those that name a field other than the one the budget is split by, count toward a budget's limits: at most 100 active and scheduled overrides, and at most 300 references in their `scope.filters`. On a pooled budget that is every override. Every override counts toward the organization's limits on its overrides and on what its gateways have to know of them. An edit fails with `403` and the `quota-exceeded` problem when it makes an override count that didn't and the budget then has more than 100, when it adds references and the budget then has more than 300, when it takes the budget's enforcement rule past its size where the rule fit, or when it takes what the gateways have to know past the organization's limit. So moving an override of a person to everyone can fail on the count even though it removes a reference. Nothing is saved.
- After the write is stored, the service evaluates the budget's notification rule for the current budget window, so a threshold that spend reaches under the changed limit fires at once. If that evaluation fails, the request still succeeds, and the threshold fires at the next evaluation after a usage event.
- If the budget is an exemption, or the body is invalid, the request fails with `400`. If the caller can read the budget but can't replace it, the request fails with `403`. If the organization has no override with this identifier on a budget the caller can see, or either identifier isn't a valid UUID, the request fails with `404`. The service assigns override IDs, so the request never creates one.
- If the override is ended or cancelled, the request fails with `409`.

### Example Usage

<!-- UsageSnippet language="go" operationID="upsert-cost-budget-override" method="put" path="/v1/ai-cost-management/budgets/{budgetId}/overrides/{overrideId}" -->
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

    res, err := s.Budgets.UpsertCostBudgetOverride(ctx, operations.UpsertCostBudgetOverrideRequest{
        BudgetID: "f6367f16-a243-4a9e-8c85-e5a7708f8a60",
        OverrideID: "2e24cc1a-141d-4d02-8c91-fd0c08b82afd",
        RequestBody: operations.CreateUpsertCostBudgetOverrideRequestBodyUnlimited(
            components.AICostUnlimitedBudgetOverrideInput{
                Scope: components.AICostUnlimitedBudgetOverrideInputScope{
                    Filters: []components.AICostBudgetOverrideScopePredicate{
                        components.CreateAICostBudgetOverrideScopePredicateIn(
                            components.AICostBudgetOverrideScopeValueListPredicate{
                                Field: components.AICostBudgetOverrideScopeValueListPredicateFieldSubject,
                                Op: components.AICostBudgetOverrideScopeValueListPredicateOpIn,
                                Value: []string{
                                    "<value 1>",
                                    "<value 2>",
                                },
                            },
                        ),
                    },
                },
                Validity: components.AICostBudgetOverrideValidityInput{
                    EndsAt: sdkkonnectgo.Pointer("<value>"),
                },
                Reason: "<value>",
            },
        ),
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.AICostBudgetOverride != nil {
        switch res.AICostBudgetOverride.Type {
            case components.AICostBudgetOverrideTypeAdd:
                // res.AICostBudgetOverride.AICostAddBudgetOverride is populated
            case components.AICostBudgetOverrideTypeSet:
                // res.AICostBudgetOverride.AICostSetBudgetOverride is populated
            case components.AICostBudgetOverrideTypeUnlimited:
                // res.AICostBudgetOverride.AICostUnlimitedBudgetOverride is populated
        }

    }
}
```

### Parameters

| Parameter                                                                                                | Type                                                                                                     | Required                                                                                                 | Description                                                                                              |
| -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- |
| `ctx`                                                                                                    | [context.Context](https://pkg.go.dev/context#Context)                                                    | :heavy_check_mark:                                                                                       | The context to use for the request.                                                                      |
| `request`                                                                                                | [operations.UpsertCostBudgetOverrideRequest](../../models/operations/upsertcostbudgetoverriderequest.md) | :heavy_check_mark:                                                                                       | The request object to use for the request.                                                               |
| `opts`                                                                                                   | [][operations.Option](../../models/operations/option.md)                                                 | :heavy_minus_sign:                                                                                       | The options for this request.                                                                            |

### Response

**[*operations.UpsertCostBudgetOverrideResponse](../../models/operations/upsertcostbudgetoverrideresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.ConflictError     | 409                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## UpdateCostBudgetOverride

Changes part of a scheduled or active override with a JSON Merge Patch and returns it.

- An omitted member keeps its stored value. `scope`, `validity`, `amount`, and `limit` merge member by member, so `{"amount": {"value": "42"}}` keeps the stored currency, and `scope.filters` replaces the stored list whole.
- The service validates the merged override against the rules of a replacement body, and an invalid result fails with `400`.
- `labels` and `managed_by` merge per key, and a key set to `null` is removed.
- `validity.ends_at` set to `null` makes a standing override.
- A changed `scope.filters` that no request the budget counts can match fails with `400`, as on a create.
- The merged override must hold exactly the money field of its `effect`, so a patch that changes `effect` sends `null` for the old money field and a complete value for the new one. A missing or leftover money field fails with `400` naming it.
- Every patch carries a `reason`, so an empty patch fails with `400`.
- A write that changes the override records an `override_updated` budget event with the caller, `reason`, and both sides of the change. A write that changes nothing records no event.
- Only overrides for everyone, and those that name a field other than the one the budget is split by, count toward a budget's limits: at most 100 active and scheduled overrides, and at most 300 references in their `scope.filters`. On a pooled budget that is every override. Every override counts toward the organization's limits on its overrides and on what its gateways have to know of them. An edit fails with `403` and the `quota-exceeded` problem when it makes an override count that didn't and the budget then has more than 100, when it adds references and the budget then has more than 300, when it takes the budget's enforcement rule past its size where the rule fit, or when it takes what the gateways have to know past the organization's limit. So moving an override of a person to everyone can fail on the count even though it removes a reference. Nothing is saved.
- After the write is stored, the service evaluates the budget's notification rule for the current budget window, so a threshold that spend reaches under the changed limit fires at once. If that evaluation fails, the request still succeeds, and the threshold fires at the next evaluation after a usage event.
- The body is `application/merge-patch+json` or `application/json`. Any other media type fails with `415`.
- If the budget is an exemption, or the patch or its result is invalid, the request fails with `400`. If the caller can read the budget but can't replace it, the request fails with `403`. If the organization has no override with this identifier on a budget the caller can see, or either identifier isn't a valid UUID, the request fails with `404`.
- If the override is ended or cancelled, the request fails with `409`.

### Example Usage

<!-- UsageSnippet language="go" operationID="update-cost-budget-override" method="patch" path="/v1/ai-cost-management/budgets/{budgetId}/overrides/{overrideId}" -->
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

    res, err := s.Budgets.UpdateCostBudgetOverride(ctx, operations.UpdateCostBudgetOverrideRequest{
        BudgetID: "575943f3-ab6c-4503-938d-918c3d315f1d",
        OverrideID: "ce229443-924e-4a69-b6a5-893fee8646b4",
        AICostBudgetOverridePatch: components.AICostBudgetOverridePatch{
            Reason: "<value>",
        },
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.AICostBudgetOverride != nil {
        switch res.AICostBudgetOverride.Type {
            case components.AICostBudgetOverrideTypeAdd:
                // res.AICostBudgetOverride.AICostAddBudgetOverride is populated
            case components.AICostBudgetOverrideTypeSet:
                // res.AICostBudgetOverride.AICostSetBudgetOverride is populated
            case components.AICostBudgetOverrideTypeUnlimited:
                // res.AICostBudgetOverride.AICostUnlimitedBudgetOverride is populated
        }

    }
}
```

### Parameters

| Parameter                                                                                                | Type                                                                                                     | Required                                                                                                 | Description                                                                                              |
| -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- |
| `ctx`                                                                                                    | [context.Context](https://pkg.go.dev/context#Context)                                                    | :heavy_check_mark:                                                                                       | The context to use for the request.                                                                      |
| `request`                                                                                                | [operations.UpdateCostBudgetOverrideRequest](../../models/operations/updatecostbudgetoverriderequest.md) | :heavy_check_mark:                                                                                       | The request object to use for the request.                                                               |
| `opts`                                                                                                   | [][operations.Option](../../models/operations/option.md)                                                 | :heavy_minus_sign:                                                                                       | The options for this request.                                                                            |

### Response

**[*operations.UpdateCostBudgetOverrideResponse](../../models/operations/updatecostbudgetoverrideresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.ConflictError     | 409                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## DeleteCostBudgetOverride

Deletes an override's record, in any state. A scheduled or active override stops applying at the write time. Deleting the same override again fails with `404`.

The write records an `override_deleted` budget event with the caller and the override as it was. The request takes no reason; to stop an override with a reason and keep its record, use the end operation. The override's earlier budget events stay.

After the write is stored, the service evaluates the budget's notification rule for the current budget window, so a threshold that spend reaches under the changed limit fires at once. If that evaluation fails, the request still succeeds, and the threshold fires at the next evaluation after a usage event.

If the budget is an exemption, the request fails with `400`, and `invalid_parameters` names `budgetId`. If the caller can read the budget but can't replace it, the request fails with `403`. If the organization has no override with this identifier on a budget the caller can see, or either identifier isn't a valid UUID, the request fails with `404`.

### Example Usage

<!-- UsageSnippet language="go" operationID="delete-cost-budget-override" method="delete" path="/v1/ai-cost-management/budgets/{budgetId}/overrides/{overrideId}" -->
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

    res, err := s.Budgets.DeleteCostBudgetOverride(ctx, "352fe41b-e964-4094-b692-9564182a3f52", "ba5df487-a5b0-41ca-a423-0dbbbe281363")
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
| `budgetID`                                               | `string`                                                 | :heavy_check_mark:                                       | The `id` of the budget.                                  |
| `overrideID`                                             | `string`                                                 | :heavy_check_mark:                                       | The `id` of the override.                                |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |

### Response

**[*operations.DeleteCostBudgetOverrideResponse](../../models/operations/deletecostbudgetoverrideresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## EndCostBudgetOverride

Stops an override at the server's write time and returns it, keeping its record. `state` in the response says what happened:

- An active override ends: `validity.ends_at` becomes the write time, and `state` is `ended`.
- A scheduled override is cancelled: `cancelled_at` becomes the write time, `validity` keeps the planned bounds, and `state` is `cancelled`.

The request's `reason` becomes the override's `reason`, and the write records an `override_ended` or `override_cancelled` budget event with the caller. To end an override at a later time, update `validity.ends_at` instead.

After the write is stored, the service evaluates the budget's notification rule for the current budget window, so a threshold that spend reaches under the changed limit fires at once. If that evaluation fails, the request still succeeds, and the threshold fires at the next evaluation after a usage event.

If the budget is an exemption, or the body is invalid, the request fails with `400`. If the caller can read the budget but can't replace it, the request fails with `403`. If the organization has no override with this identifier on a budget the caller can see, or either identifier isn't a valid UUID, the request fails with `404`. If the override is already ended or cancelled, the request fails with `409`.

### Example Usage

<!-- UsageSnippet language="go" operationID="end-cost-budget-override" method="post" path="/v1/ai-cost-management/budgets/{budgetId}/overrides/{overrideId}/end" -->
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

    res, err := s.Budgets.EndCostBudgetOverride(ctx, operations.EndCostBudgetOverrideRequest{
        BudgetID: "4fa2863f-d28d-4839-8fe1-84d071e2a5e0",
        OverrideID: "17a185e6-3cda-46a7-9cd4-ac533a96ec7a",
        AICostBudgetOverrideEndInput: components.AICostBudgetOverrideEndInput{
            Reason: "<value>",
        },
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.AICostBudgetOverride != nil {
        switch res.AICostBudgetOverride.Type {
            case components.AICostBudgetOverrideTypeAdd:
                // res.AICostBudgetOverride.AICostAddBudgetOverride is populated
            case components.AICostBudgetOverrideTypeSet:
                // res.AICostBudgetOverride.AICostSetBudgetOverride is populated
            case components.AICostBudgetOverrideTypeUnlimited:
                // res.AICostBudgetOverride.AICostUnlimitedBudgetOverride is populated
        }

    }
}
```

### Parameters

| Parameter                                                                                          | Type                                                                                               | Required                                                                                           | Description                                                                                        |
| -------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------- |
| `ctx`                                                                                              | [context.Context](https://pkg.go.dev/context#Context)                                              | :heavy_check_mark:                                                                                 | The context to use for the request.                                                                |
| `request`                                                                                          | [operations.EndCostBudgetOverrideRequest](../../models/operations/endcostbudgetoverriderequest.md) | :heavy_check_mark:                                                                                 | The request object to use for the request.                                                         |
| `opts`                                                                                             | [][operations.Option](../../models/operations/option.md)                                           | :heavy_minus_sign:                                                                                 | The options for this request.                                                                      |

### Response

**[*operations.EndCostBudgetOverrideResponse](../../models/operations/endcostbudgetoverrideresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.ConflictError     | 409                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## ListCostNotificationEvents

Returns a page of the organization's threshold events, newest first unless the request sets `sort`. Each event is a recorded threshold crossing of a budget's notification rule. `budget` is a reference unless the request sends `expand=budget`, which renders the full budget. Channel tests are notification events too, but this list never includes them.

Events with the same `fired_at` are ordered by `budget.id`, then by `threshold.percent`, then by `value`. Filters on `deliveries.status` and `deliveries.channel.id` select events with at least one matching delivery. When both are present, they must match the same delivery.

For a caller whose access covers only particular principals or groups, the list holds only the threshold events of the budgets that caller can read. A caller who sees only their own derived budget reads only that derived budget's events, and none on a budget with `each` set to `subject_id`.

### Example Usage

<!-- UsageSnippet language="go" operationID="list-cost-notification-events" method="get" path="/v1/ai-cost-management/notification-events" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"github.com/Kong/sdk-konnect-go/types"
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

    res, err := s.Budgets.ListCostNotificationEvents(ctx, operations.ListCostNotificationEventsRequest{
        Filter: &components.AICostNotificationEventFilterParameters{
            FiredAt: sdkkonnectgo.Pointer(components.CreateDateTimeFieldFilterDateTimeFieldLTFilter(
                components.DateTimeFieldLTFilter{
                    Lt: types.MustTimeFromString("2022-03-30T07:20:50Z"),
                },
            )),
        },
    })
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
| `request`                                                                                                    | [operations.ListCostNotificationEventsRequest](../../models/operations/listcostnotificationeventsrequest.md) | :heavy_check_mark:                                                                                           | The request object to use for the request.                                                                   |
| `opts`                                                                                                       | [][operations.Option](../../models/operations/option.md)                                                     | :heavy_minus_sign:                                                                                           | The options for this request.                                                                                |

### Response

**[*operations.ListCostNotificationEventsResponse](../../models/operations/listcostnotificationeventsresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## GetCostNotificationEvent

Returns one notification event of either kind: a threshold event, with `kind` set to `threshold`, or a channel test, with `kind` set to `test`. A threshold event's `budget` is a reference unless the request sends `expand=budget`, which renders the full budget. Reading a test event shows the outcome of a test sent with `POST /v1/ai-cost-management/notification-channels/{channelId}/tests`.

A caller whose access covers only particular principals or groups reads only the threshold events that the event list shows them. For such a caller, any other event, including every channel test, fails with `404`. If the organization has no notification event with this identifier, or the identifier isn't a valid UUID, the request fails with `404`.

### Example Usage

<!-- UsageSnippet language="go" operationID="get-cost-notification-event" method="get" path="/v1/ai-cost-management/notification-events/{eventId}" -->
```go
package main

import(
	"context"
	"github.com/Kong/sdk-konnect-go/models/components"
	sdkkonnectgo "github.com/Kong/sdk-konnect-go"
	"log"
	"github.com/Kong/sdk-konnect-go/models/operations"
)

func main() {
    ctx := context.Background()

    s := sdkkonnectgo.New(
        sdkkonnectgo.WithSecurity(components.Security{
            PersonalAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.Budgets.GetCostNotificationEvent(ctx, "d9231635-1342-4b3f-9d8d-3954c292bc2e", nil)
    if err != nil {
        log.Fatal(err)
    }
    if res.OneOf != nil {
        switch res.OneOf.Type {
            case operations.GetCostNotificationEventResponseBodyTypeThreshold:
                // res.OneOf.AICostNotificationThresholdEvent is populated
            case operations.GetCostNotificationEventResponseBodyTypeTest:
                // res.OneOf.AICostNotificationTestEvent is populated
        }

    }
}
```

### Parameters

| Parameter                                                                                                                                                                | Type                                                                                                                                                                     | Required                                                                                                                                                                 | Description                                                                                                                                                              |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `ctx`                                                                                                                                                                    | [context.Context](https://pkg.go.dev/context#Context)                                                                                                                    | :heavy_check_mark:                                                                                                                                                       | The context to use for the request.                                                                                                                                      |
| `eventID`                                                                                                                                                                | `string`                                                                                                                                                                 | :heavy_check_mark:                                                                                                                                                       | The `id` of the notification event.                                                                                                                                      |
| `expand`                                                                                                                                                                 | `*string`                                                                                                                                                                | :heavy_minus_sign:                                                                                                                                                       | The references to render as full resources, as a comma-separated list of paths. Accepts `budget`. Without it, a reference renders as an object with the resource's `id`. |
| `opts`                                                                                                                                                                   | [][operations.Option](../../models/operations/option.md)                                                                                                                 | :heavy_minus_sign:                                                                                                                                                       | The options for this request.                                                                                                                                            |

### Response

**[*operations.GetCostNotificationEventResponse](../../models/operations/getcostnotificationeventresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |