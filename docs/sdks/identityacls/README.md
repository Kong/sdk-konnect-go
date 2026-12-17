# IdentityACLs

## Overview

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


### Example Usage: UnauthorizedExample

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="UnauthorizedExample" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyRaw(
        components.ACLCedarBody{
            Type: components.ACLCedarBodyTypeRaw,
            DisplayName: "Autumn40",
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
### Example Usage: createAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="createAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "Group kongerz model access",
            Anchor: sdkkonnectgo.Pointer(components.CreateACLAnchorInputGroup(
                components.ACLGroupAnchorInput{
                    Type: components.ACLGroupAnchorTypeGroup,
                    ID: sdkkonnectgo.Pointer("45541c2e-9b4d-4c6e-8a1f-2d7e5b9c0a41"),
                    DirectoryID: sdkkonnectgo.Pointer("12341c2e-9b4d-4c6e-8a1f-2d7e5b9c0a41"),
                },
            )),
            Effect: components.ACLEffectAllow,
            Resources: []components.ACLResource{
                components.CreateACLResourceModel(
                    components.ACLModelResource{
                        Type: components.ACLModelResourceTypeModel,
                        ModelID: "claude-sonnet-4-5",
                        Provider: sdkkonnectgo.Pointer("anthropic"),
                    },
                ),
            },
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
### Example Usage: createAgentAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="createAgentAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "Agent support-bot MCP access",
            Anchor: sdkkonnectgo.Pointer(components.CreateACLAnchorInputAgent(
                components.ACLAgentAnchorInput{
                    Type: components.ACLAgentAnchorTypeAgent,
                    ID: sdkkonnectgo.Pointer("7e1f3a2b-5c4d-4e6f-9a8b-0c1d2e3f4a5b"),
                    DirectoryID: sdkkonnectgo.Pointer("12341c2e-9b4d-4c6e-8a1f-2d7e5b9c0a41"),
                },
            )),
            Effect: components.ACLEffectAllow,
            Resources: []components.ACLResource{
                components.CreateACLResourceMcpServer(
                    components.ACLMcpServerResource{
                        Type: components.ACLMcpServerResourceTypeMcpServer,
                        Name: "*",
                    },
                ),
            },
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
### Example Usage: createEveryBasePrincipalAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="createEveryBasePrincipalAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "No AI models for base principals",
            Anchor: sdkkonnectgo.Pointer(components.CreateACLAnchorInputPrincipal(
                components.ACLPrincipalAnchorInput{
                    Type: components.ACLPrincipalAnchorTypePrincipal,
                },
            )),
            Effect: components.ACLEffectDeny,
            Resources: []components.ACLResource{
                components.CreateACLResourceModel(
                    components.ACLModelResource{
                        Type: components.ACLModelResourceTypeModel,
                        ModelID: "*",
                    },
                ),
            },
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
### Example Usage: createEveryGroupAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="createEveryGroupAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "No claude-opus-4-1 for group keys",
            Anchor: sdkkonnectgo.Pointer(components.CreateACLAnchorInputGroup(
                components.ACLGroupAnchorInput{
                    Type: components.ACLGroupAnchorTypeGroup,
                },
            )),
            Effect: components.ACLEffectDeny,
            Resources: []components.ACLResource{
                components.CreateACLResourceModel(
                    components.ACLModelResource{
                        Type: components.ACLModelResourceTypeModel,
                        ModelID: "claude-opus-4-1",
                    },
                ),
            },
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
### Example Usage: createEveryProjectAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="createEveryProjectAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "Every project may use claude-sonnet-4-5",
            Anchor: sdkkonnectgo.Pointer(components.CreateACLAnchorInputProject(
                components.ACLProjectAnchorInput{
                    Type: components.ACLProjectAnchorTypeProject,
                },
            )),
            Effect: components.ACLEffectAllow,
            Resources: []components.ACLResource{
                components.CreateACLResourceModel(
                    components.ACLModelResource{
                        Type: components.ACLModelResourceTypeModel,
                        ModelID: "claude-sonnet-4-5",
                    },
                ),
            },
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
### Example Usage: createEveryUserAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="createEveryUserAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "No claude-opus-4-1 for any user",
            Anchor: sdkkonnectgo.Pointer(components.CreateACLAnchorInputUser(
                components.ACLUserAnchorInput{
                    Type: components.ACLUserAnchorTypeUser,
                },
            )),
            Effect: components.ACLEffectDeny,
            Resources: []components.ACLResource{
                components.CreateACLResourceModel(
                    components.ACLModelResource{
                        Type: components.ACLModelResourceTypeModel,
                        ModelID: "claude-opus-4-1",
                    },
                ),
            },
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
### Example Usage: createMcpServerAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="createMcpServerAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "User kongerz datadog tools deny",
            Anchor: sdkkonnectgo.Pointer(components.CreateACLAnchorInputUser(
                components.ACLUserAnchorInput{
                    Type: components.ACLUserAnchorTypeUser,
                    ID: sdkkonnectgo.Pointer("45541c2e-9b4d-4c6e-8a1f-2d7e5b9c0a41"),
                    DirectoryID: sdkkonnectgo.Pointer("12341c2e-9b4d-4c6e-8a1f-2d7e5b9c0a41"),
                },
            )),
            Effect: components.ACLEffectDeny,
            Resources: []components.ACLResource{
                components.CreateACLResourceMcpServer(
                    components.ACLMcpServerResource{
                        Type: components.ACLMcpServerResourceTypeMcpServer,
                        Name: "datadog",
                        Tools: []string{
                            "get_weather",
                            "get_alerts",
                        },
                    },
                ),
            },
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
### Example Usage: createModelListAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="createModelListAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "Group kongerz chat models",
            Anchor: sdkkonnectgo.Pointer(components.CreateACLAnchorInputGroup(
                components.ACLGroupAnchorInput{
                    Type: components.ACLGroupAnchorTypeGroup,
                    ID: sdkkonnectgo.Pointer("45541c2e-9b4d-4c6e-8a1f-2d7e5b9c0a41"),
                    DirectoryID: sdkkonnectgo.Pointer("12341c2e-9b4d-4c6e-8a1f-2d7e5b9c0a41"),
                },
            )),
            Effect: components.ACLEffectAllow,
            Resources: []components.ACLResource{
                components.CreateACLResourceModel(
                    components.ACLModelResource{
                        Type: components.ACLModelResourceTypeModel,
                        ModelID: "claude-sonnet-4-5",
                    },
                ),
                components.CreateACLResourceModel(
                    components.ACLModelResource{
                        Type: components.ACLModelResourceTypeModel,
                        ModelID: "gpt-4o",
                    },
                ),
            },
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
### Example Usage: createPrincipalAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="createPrincipalAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "Base principal sonnet deny",
            Anchor: sdkkonnectgo.Pointer(components.CreateACLAnchorInputPrincipal(
                components.ACLPrincipalAnchorInput{
                    Type: components.ACLPrincipalAnchorTypePrincipal,
                    ID: sdkkonnectgo.Pointer("019ebd0c-1dad-7b38-8942-e968eb19780c"),
                    DirectoryID: sdkkonnectgo.Pointer("12341c2e-9b4d-4c6e-8a1f-2d7e5b9c0a41"),
                },
            )),
            Effect: components.ACLEffectDeny,
            Resources: []components.ACLResource{
                components.CreateACLResourceModel(
                    components.ACLModelResource{
                        Type: components.ACLModelResourceTypeModel,
                        ModelID: "claude-sonnet-4-5",
                    },
                ),
            },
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
### Example Usage: createProjectAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="createProjectAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "Project support-bot model access",
            Anchor: sdkkonnectgo.Pointer(components.CreateACLAnchorInputProject(
                components.ACLProjectAnchorInput{
                    Type: components.ACLProjectAnchorTypeProject,
                    ID: sdkkonnectgo.Pointer("2b4d6f8a-0c1e-4a3b-8d5f-7a9b1c3d5e7f"),
                    DirectoryID: sdkkonnectgo.Pointer("12341c2e-9b4d-4c6e-8a1f-2d7e5b9c0a41"),
                },
            )),
            Effect: components.ACLEffectAllow,
            Resources: []components.ACLResource{
                components.CreateACLResourceModel(
                    components.ACLModelResource{
                        Type: components.ACLModelResourceTypeModel,
                        ModelID: "claude-sonnet-4-5",
                    },
                ),
            },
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
### Example Usage: createRawAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="createRawAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyRaw(
        components.ACLCedarBody{
            Type: components.ACLCedarBodyTypeRaw,
            DisplayName: "Org-wide raw policy",
            CedarPolicy: "permit(\n  principal,\n  action,\n  resource\n);",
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
### Example Usage: createWholeProviderAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="createWholeProviderAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "Group kongerz Anthropic models",
            Anchor: sdkkonnectgo.Pointer(components.CreateACLAnchorInputGroup(
                components.ACLGroupAnchorInput{
                    Type: components.ACLGroupAnchorTypeGroup,
                    ID: sdkkonnectgo.Pointer("45541c2e-9b4d-4c6e-8a1f-2d7e5b9c0a41"),
                    DirectoryID: sdkkonnectgo.Pointer("12341c2e-9b4d-4c6e-8a1f-2d7e5b9c0a41"),
                },
            )),
            Effect: components.ACLEffectAllow,
            Resources: []components.ACLResource{
                components.CreateACLResourceModel(
                    components.ACLModelResource{
                        Type: components.ACLModelResourceTypeModel,
                        ModelID: "*",
                        Provider: sdkkonnectgo.Pointer("anthropic"),
                    },
                ),
            },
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
### Example Usage: definitionAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="definitionAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyRaw(
        components.ACLCedarBody{
            Type: components.ACLCedarBodyTypeRaw,
            DisplayName: "Loren42",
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
### Example Usage: modelListAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="modelListAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "Tia_Weber22",
            Effect: components.ACLEffectAllow,
            Resources: []components.ACLResource{
                components.CreateACLResourceMcpServer(
                    components.ACLMcpServerResource{
                        Type: components.ACLMcpServerResourceTypeMcpServer,
                        Name: "<value>",
                    },
                ),
            },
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
### Example Usage: principalAnchoredAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="principalAnchoredAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyRaw(
        components.ACLCedarBody{
            Type: components.ACLCedarBodyTypeRaw,
            DisplayName: "Rhea.Wuckert",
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
### Example Usage: projectAnchoredAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="projectAnchoredAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyRaw(
        components.ACLCedarBody{
            Type: components.ACLCedarBodyTypeRaw,
            DisplayName: "Werner.Durgan19",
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
### Example Usage: rawAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="rawAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyRaw(
        components.ACLCedarBody{
            Type: components.ACLCedarBodyTypeRaw,
            DisplayName: "Thea_Bernhard",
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
### Example Usage: typeWideAgentAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="typeWideAgentAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyRaw(
        components.ACLCedarBody{
            Type: components.ACLCedarBodyTypeRaw,
            DisplayName: "Lon59",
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
### Example Usage: userAnchoredAcl

<!-- UsageSnippet language="go" operationID="createIdentityAcl" method="post" path="/v1/policies/acls" example="userAnchoredAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.CreateIdentityACL(ctx, components.CreateCreateACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "Javonte_Streich",
            Effect: components.ACLEffectAllow,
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

<!-- UsageSnippet language="go" operationID="listIdentityAcls" method="get" path="/v1/policies/acls" example="listAcls" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.ListIdentityAcls(ctx, operations.ListIdentityAclsRequest{
        Page: &components.CursorPageParameters{
            Size: sdkkonnectgo.Pointer[int64](10),
            After: sdkkonnectgo.Pointer("ewogICJpZCI6ICJoZWxsbyB3b3JsZCIKfQ"),
            Before: sdkkonnectgo.Pointer("ewogICJpZCI6ICJoZWxsbyB3b3JsZCIKfQ"),
        },
        Sort: sdkkonnectgo.Pointer("created_at desc"),
        Filter: &operations.ListIdentityAclsQueryParamFilter{
            AnchorID: &operations.AnchorID{
                Eq: sdkkonnectgo.Pointer("?filter[field_name_here][eq]=foo"),
                Neq: sdkkonnectgo.Pointer("?filter[field_name_here][neq]=bar"),
            },
            AnchorType: &operations.AnchorType{
                Eq: sdkkonnectgo.Pointer("?filter[field_name_here][eq]=foo"),
                Oeq: sdkkonnectgo.Pointer("?filter[field_name_here][oeq]=foo,bar"),
            },
        },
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

### Example Usage: definitionAcl

<!-- UsageSnippet language="go" operationID="getIdentityAcl" method="get" path="/v1/policies/acls/{aclId}" example="definitionAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.GetIdentityACL(ctx, "1472914c-497c-4699-ae3b-f768b8ff1c91")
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
### Example Usage: modelListAcl

<!-- UsageSnippet language="go" operationID="getIdentityAcl" method="get" path="/v1/policies/acls/{aclId}" example="modelListAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.GetIdentityACL(ctx, "bffa1602-9a5b-4206-af6a-cef8fa87cf74")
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
### Example Usage: principalAnchoredAcl

<!-- UsageSnippet language="go" operationID="getIdentityAcl" method="get" path="/v1/policies/acls/{aclId}" example="principalAnchoredAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.GetIdentityACL(ctx, "66a4018f-105e-4637-96e8-231e739a867b")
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
### Example Usage: projectAnchoredAcl

<!-- UsageSnippet language="go" operationID="getIdentityAcl" method="get" path="/v1/policies/acls/{aclId}" example="projectAnchoredAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.GetIdentityACL(ctx, "7f6942dd-e2b5-4553-ba18-9cc1806f2b0d")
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
### Example Usage: rawAcl

<!-- UsageSnippet language="go" operationID="getIdentityAcl" method="get" path="/v1/policies/acls/{aclId}" example="rawAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.GetIdentityACL(ctx, "f4404d7a-9542-4e09-9ba4-f3e5c8be0e39")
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
### Example Usage: typeWideAgentAcl

<!-- UsageSnippet language="go" operationID="getIdentityAcl" method="get" path="/v1/policies/acls/{aclId}" example="typeWideAgentAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.GetIdentityACL(ctx, "ded43bf7-1dc8-4dbb-b50a-cbd168d65e6c")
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
### Example Usage: userAnchoredAcl

<!-- UsageSnippet language="go" operationID="getIdentityAcl" method="get" path="/v1/policies/acls/{aclId}" example="userAnchoredAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.GetIdentityACL(ctx, "ed0f4d42-a96f-425b-af2a-d4e88279501b")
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


### Example Usage: UnauthorizedExample

<!-- UsageSnippet language="go" operationID="replaceIdentityAcl" method="put" path="/v1/policies/acls/{aclId}" example="UnauthorizedExample" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.ReplaceIdentityACL(ctx, "8b250ebc-8ae0-4d12-b0df-09dba86e1913", components.CreateReplaceACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "Fay_Bartoletti",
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
### Example Usage: definitionAcl

<!-- UsageSnippet language="go" operationID="replaceIdentityAcl" method="put" path="/v1/policies/acls/{aclId}" example="definitionAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.ReplaceIdentityACL(ctx, "06e1d744-bccc-46aa-9a52-3992cf15af87", components.CreateReplaceACLBodyRaw(
        components.ACLCedarBody{
            Type: components.ACLCedarBodyTypeRaw,
            DisplayName: "Hailey.Pfannerstill",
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
### Example Usage: modelListAcl

<!-- UsageSnippet language="go" operationID="replaceIdentityAcl" method="put" path="/v1/policies/acls/{aclId}" example="modelListAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.ReplaceIdentityACL(ctx, "eadf9c80-3e83-4608-86fc-a81df63d1dfc", components.CreateReplaceACLBodyRaw(
        components.ACLCedarBody{
            Type: components.ACLCedarBodyTypeRaw,
            DisplayName: "Libby_Medhurst87",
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
### Example Usage: principalAnchoredAcl

<!-- UsageSnippet language="go" operationID="replaceIdentityAcl" method="put" path="/v1/policies/acls/{aclId}" example="principalAnchoredAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.ReplaceIdentityACL(ctx, "eb371f54-2cbb-4183-a010-71464e3b430e", components.CreateReplaceACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "Sabrina_Stamm",
            Effect: components.ACLEffectAllow,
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
### Example Usage: projectAnchoredAcl

<!-- UsageSnippet language="go" operationID="replaceIdentityAcl" method="put" path="/v1/policies/acls/{aclId}" example="projectAnchoredAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.ReplaceIdentityACL(ctx, "11b497cf-1b01-44d7-9f51-16cd6c693133", components.CreateReplaceACLBodyRaw(
        components.ACLCedarBody{
            Type: components.ACLCedarBodyTypeRaw,
            DisplayName: "Jakob_Williamson",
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
### Example Usage: rawAcl

<!-- UsageSnippet language="go" operationID="replaceIdentityAcl" method="put" path="/v1/policies/acls/{aclId}" example="rawAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.ReplaceIdentityACL(ctx, "aab05bed-a6d2-4691-a525-3707307d055e", components.CreateReplaceACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "Myrtie.Rogahn43",
            Effect: components.ACLEffectAllow,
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
### Example Usage: replaceAcl

<!-- UsageSnippet language="go" operationID="replaceIdentityAcl" method="put" path="/v1/policies/acls/{aclId}" example="replaceAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.ReplaceIdentityACL(ctx, "607f89ee-5160-4996-9e58-eccde92f80eb", components.CreateReplaceACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "User kongerz datadog tools deny",
            Anchor: sdkkonnectgo.Pointer(components.CreateACLAnchorInputUser(
                components.ACLUserAnchorInput{
                    Type: components.ACLUserAnchorTypeUser,
                    ID: sdkkonnectgo.Pointer("45541c2e-9b4d-4c6e-8a1f-2d7e5b9c0a41"),
                    DirectoryID: sdkkonnectgo.Pointer("12341c2e-9b4d-4c6e-8a1f-2d7e5b9c0a41"),
                },
            )),
            Effect: components.ACLEffectDeny,
            Resources: []components.ACLResource{
                components.CreateACLResourceMcpServer(
                    components.ACLMcpServerResource{
                        Type: components.ACLMcpServerResourceTypeMcpServer,
                        Name: "datadog",
                        Tools: []string{
                            "get_weather",
                        },
                    },
                ),
            },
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
### Example Usage: replaceRawAcl

<!-- UsageSnippet language="go" operationID="replaceIdentityAcl" method="put" path="/v1/policies/acls/{aclId}" example="replaceRawAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.ReplaceIdentityACL(ctx, "22646e2b-8e0c-45a9-9243-9ddfaa018859", components.CreateReplaceACLBodyRaw(
        components.ACLCedarBody{
            Type: components.ACLCedarBodyTypeRaw,
            DisplayName: "Org-wide raw policy",
            CedarPolicy: "forbid(\n  principal,\n  action,\n  resource\n);",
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
### Example Usage: typeWideAgentAcl

<!-- UsageSnippet language="go" operationID="replaceIdentityAcl" method="put" path="/v1/policies/acls/{aclId}" example="typeWideAgentAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.ReplaceIdentityACL(ctx, "f2e01fe9-0412-4f0a-af34-3c56fd8fde73", components.CreateReplaceACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "Russel_Robel",
            Effect: components.ACLEffectAllow,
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
### Example Usage: userAnchoredAcl

<!-- UsageSnippet language="go" operationID="replaceIdentityAcl" method="put" path="/v1/policies/acls/{aclId}" example="userAnchoredAcl" -->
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.ReplaceIdentityACL(ctx, "9a7d3835-5a25-47f5-8f76-6192a81490f5", components.CreateReplaceACLBodyDefinition(
        components.ACLDefinition{
            Type: components.ACLDefinitionTypeDefinition,
            DisplayName: "Clare.Schmidt35",
            Effect: components.ACLEffectAllow,
            Resources: []components.ACLResource{
                components.CreateACLResourceMcpServer(
                    components.ACLMcpServerResource{
                        Type: components.ACLMcpServerResourceTypeMcpServer,
                        Name: "<value>",
                    },
                ),
            },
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
            SystemAccountAccessToken: sdkkonnectgo.Pointer("<YOUR_BEARER_TOKEN_HERE>"),
        }),
    )

    res, err := s.IdentityACLs.DeleteIdentityACL(ctx, "cbaf86f2-051f-45d6-9c64-db5f45016292")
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