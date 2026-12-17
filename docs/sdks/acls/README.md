# Acls

## Overview

ACLs define access control entries that allow or deny access to a resource type. An ACL is anchored to a principal (a group, user, agent, project, or base principal) through its `anchor` and applies to that principal (for a group with an id, every principal that is a member of it) or, for an anchor without an id, to every principal of that type in the organization; an ACL without an anchor applies to the whole organization — a definition-form ACL's generated policy is unscoped, while a raw ACL's own `cedar_policy` text decides its coverage. Supports `Model` ACLs on upstream AI models and `McpServer` ACLs on Model Context Protocol servers and their tools.


### Available Operations

* [CreateIdentityACL](#createidentityacl) - Create an ACL
* [ListIdentityAcls](#listidentityacls) - List ACLs
* [GetIdentityACL](#getidentityacl) - Get an ACL
* [ReplaceIdentityACL](#replaceidentityacl) - Replace an ACL
* [DeleteIdentityACL](#deleteidentityacl) - Delete an ACL

## CreateIdentityACL

Creates a new access control list entry.

An anchored ACL (`anchor` present) applies to the anchored principal (a group, a user, an agent, a project, or a base principal; an anchor without an id applies to every principal of that type) and is compiled into a CEDAR policy bound to that principal; the `directory_id` inside the anchor must be the anchored principal's directory. The anchor's `type` must be the principal's own type, the type the identity auth API reports for it: a base principal, a principal with no type, is anchored as `principal`. An anchor whose principal does not exist in that directory, or whose `type` does not match the principal's type, is rejected with a 404. An ACL without an anchor applies to the whole organization: a definition-form ACL's generated policy is unscoped, while a raw ACL's own `cedar_policy` text decides its coverage.

The definition form (`effect` and a list of `resources`) is compiled into a CEDAR policy, one statement per resource. All resources of an ACL currently share one `type`. A resource's `type` selects its shape: `Model` targets an upstream AI model, matched by `name` (exact or wildcard pattern, for example `glm-*`, or `*` for every model) and optionally constrained by the `provider` — a set provider keeps only the models of that provider, through ancestry; `McpServer` targets a Model Context Protocol server by id, either the whole server's tools or a granular tool selection by name — a tool selection matches the tool name on every server exposing it, not only the named one.

Alternatively a raw `cedar_policy` may be supplied, but only for an un-anchored ACL: an anchored ACL is always generated from its definition, and a raw ACL never carries a definition. Every ACL without an anchor id, raw or generated, is served to every principal and compiled as one set, so their combined `cedar_policy` bytes stay under the gateway's compile cap (256 KiB): a write that would push the organization over it is rejected with a 400.

When `effect` is `allow` the generated policy permits the matched resource; when it is `deny` the policy forbids it.


### Example Usage

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" -->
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

    res, err := s.Acls.CreateIdentityACL(ctx, components.CreateCreateACLBodyRaw(
        components.ACLCedarBody{
            Type: components.ACLCedarBodyTypeRaw,
            DisplayName: "Audra99",
            CedarPolicy: "<value>",
        },
    ))
    if err != nil {
        log.Fatal(err)
    }
    if res.KongACL != nil {
        switch res.KongACL.Type {
            case components.KongACLTypeDefinition:
                // res.KongACL.KongACLDefinitionEntry is populated
            case components.KongACLTypeRaw:
                // res.KongACL.KongACLCedarEntry is populated
        }

    }
}
```

### Parameters

| Parameter                                                            | Type                                                                 | Required                                                             | Description                                                          |
| -------------------------------------------------------------------- | -------------------------------------------------------------------- | -------------------------------------------------------------------- | -------------------------------------------------------------------- |
| `ctx`                                                                | [context.Context](https://pkg.go.dev/context#Context)                | :heavy_check_mark:                                                   | The context to use for the request.                                  |
| `request`                                                            | [components.CreateACLBody](../../models/components/createaclbody.md) | :heavy_check_mark:                                                   | The request object to use for the request.                           |
| `opts`                                                               | [][operations.Option](../../models/operations/option.md)             | :heavy_minus_sign:                                                   | The options for this request.                                        |

### Response

**[*operations.CreateIdentityACLResponse](../../models/operations/createidentityaclresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## ListIdentityAcls

Retrieves a paginated list of all ACLs in the organization.
Results can be sorted by display_name, effect, anchor_type, created_at, or updated_at.


### Example Usage

<!-- UsageSnippet language="go" operationID="listIdentityAcls" method="get" path="/v1/policies/acls" -->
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

    res, err := s.Acls.ListIdentityAcls(ctx, operations.ListIdentityAclsRequest{
        Page: &components.CursorPageParameters{
            Size: sdkkonnectgo.Pointer[int64](10),
            After: sdkkonnectgo.Pointer("ewogICJpZCI6ICJoZWxsbyB3b3JsZCIKfQ"),
            Before: sdkkonnectgo.Pointer("ewogICJpZCI6ICJoZWxsbyB3b3JsZCIKfQ"),
        },
        Sort: sdkkonnectgo.Pointer("created_at desc"),
    })
    if err != nil {
        log.Fatal(err)
    }
    if res.ListKongAcls != nil {
        // handle response
    }
}
```

### Parameters

| Parameter                                                                                | Type                                                                                     | Required                                                                                 | Description                                                                              |
| ---------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------- |
| `ctx`                                                                                    | [context.Context](https://pkg.go.dev/context#Context)                                    | :heavy_check_mark:                                                                       | The context to use for the request.                                                      |
| `request`                                                                                | [operations.ListIdentityAclsRequest](../../models/operations/listidentityaclsrequest.md) | :heavy_check_mark:                                                                       | The request object to use for the request.                                               |
| `opts`                                                                                   | [][operations.Option](../../models/operations/option.md)                                 | :heavy_minus_sign:                                                                       | The options for this request.                                                            |

### Response

**[*operations.ListIdentityAclsResponse](../../models/operations/listidentityaclsresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## GetIdentityACL

Retrieves a specific ACL by its ID.

### Example Usage

<!-- UsageSnippet language="go" operationID="getIdentityAcl" method="get" path="/v1/policies/acls/{aclId}" -->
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

    res, err := s.Acls.GetIdentityACL(ctx, "1472914c-497c-4699-ae3b-f768b8ff1c91")
    if err != nil {
        log.Fatal(err)
    }
    if res.KongACL != nil {
        switch res.KongACL.Type {
            case components.KongACLTypeDefinition:
                // res.KongACL.KongACLDefinitionEntry is populated
            case components.KongACLTypeRaw:
                // res.KongACL.KongACLCedarEntry is populated
        }

    }
}
```

### Parameters

| Parameter                                                | Type                                                     | Required                                                 | Description                                              |
| -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- | -------------------------------------------------------- |
| `ctx`                                                    | [context.Context](https://pkg.go.dev/context#Context)    | :heavy_check_mark:                                       | The context to use for the request.                      |
| `aclID`                                                  | `string`                                                 | :heavy_check_mark:                                       | Unique identifier of the ACL (UUID format)               |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |

### Response

**[*operations.GetIdentityACLResponse](../../models/operations/getidentityaclresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## ReplaceIdentityACL

Completely replaces an existing ACL with the provided data.

All fields must be specified; any omitted optional fields will be reset to their defaults. The same policy forms as creation apply: an anchored ACL carries its definition, an un-anchored ACL carries either a definition or a raw `cedar_policy`. A definition's CEDAR policy is regenerated from the new definition; a raw policy set is stored verbatim.

The body's `anchor` replaces the stored one, so a replace can add, change or remove the anchor. A new anchor is validated as on creation (a 404 when its principal does not exist in its directory or its `type` does not match the principal's type), and a raw `cedar_policy` body with an `anchor` is rejected with a 400.


### Example Usage

<!-- UsageSnippet language="go" operationID="replaceIdentityAcl" method="put" path="/v1/policies/acls/{aclId}" -->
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

    res, err := s.Acls.ReplaceIdentityACL(ctx, "160996e5-8ecc-4de9-82f8-0eb78df4441d", components.CreateReplaceACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "Alda61",
            Effect: components.ACLEffectDeny,
            Resources: []components.ACLResource{},
        },
    ))
    if err != nil {
        log.Fatal(err)
    }
    if res.KongACL != nil {
        switch res.KongACL.Type {
            case components.KongACLTypeDefinition:
                // res.KongACL.KongACLDefinitionEntry is populated
            case components.KongACLTypeRaw:
                // res.KongACL.KongACLCedarEntry is populated
        }

    }
}
```

### Parameters

| Parameter                                                              | Type                                                                   | Required                                                               | Description                                                            |
| ---------------------------------------------------------------------- | ---------------------------------------------------------------------- | ---------------------------------------------------------------------- | ---------------------------------------------------------------------- |
| `ctx`                                                                  | [context.Context](https://pkg.go.dev/context#Context)                  | :heavy_check_mark:                                                     | The context to use for the request.                                    |
| `aclID`                                                                | `string`                                                               | :heavy_check_mark:                                                     | Unique identifier of the ACL (UUID format)                             |
| `replaceACLBody`                                                       | [components.ReplaceACLBody](../../models/components/replaceaclbody.md) | :heavy_check_mark:                                                     | ACL to be replaced                                                     |
| `opts`                                                                 | [][operations.Option](../../models/operations/option.md)               | :heavy_minus_sign:                                                     | The options for this request.                                          |

### Response

**[*operations.ReplaceIdentityACLResponse](../../models/operations/replaceidentityaclresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.BadRequestError   | 400                         | application/problem+json    |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |

## DeleteIdentityACL

Permanently deletes an ACL.


### Example Usage

<!-- UsageSnippet language="go" operationID="deleteIdentityAcl" method="delete" path="/v1/policies/acls/{aclId}" -->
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

    res, err := s.Acls.DeleteIdentityACL(ctx, "cbaf86f2-051f-45d6-9c64-db5f45016292")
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
| `aclID`                                                  | `string`                                                 | :heavy_check_mark:                                       | Unique identifier of the ACL (UUID format)               |
| `opts`                                                   | [][operations.Option](../../models/operations/option.md) | :heavy_minus_sign:                                       | The options for this request.                            |

### Response

**[*operations.DeleteIdentityACLResponse](../../models/operations/deleteidentityaclresponse.md), error**

### Errors

| Error Type                  | Status Code                 | Content Type                |
| --------------------------- | --------------------------- | --------------------------- |
| sdkerrors.UnauthorizedError | 401                         | application/problem+json    |
| sdkerrors.ForbiddenError    | 403                         | application/problem+json    |
| sdkerrors.NotFoundError     | 404                         | application/problem+json    |
| sdkerrors.SDKError          | 4XX, 5XX                    | \*/\*                       |