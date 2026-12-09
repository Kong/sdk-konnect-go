# KongPrincipalAuthorizedResource

A resource the principal's access was evaluated against on one AI gateway, with
the action that guards it and the decision.



## Supported Types

### KongPrincipalAuthorizedModelResource

```go
kongPrincipalAuthorizedResource := components.CreateKongPrincipalAuthorizedResourceModel(components.KongPrincipalAuthorizedModelResource{/* values here */})
```

### KongPrincipalAuthorizedMcpResource

```go
kongPrincipalAuthorizedResource := components.CreateKongPrincipalAuthorizedResourceMcp(components.KongPrincipalAuthorizedMcpResource{/* values here */})
```

### KongPrincipalAuthorizedToolResource

```go
kongPrincipalAuthorizedResource := components.CreateKongPrincipalAuthorizedResourceTool(components.KongPrincipalAuthorizedToolResource{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch kongPrincipalAuthorizedResource.Type {
	case components.KongPrincipalAuthorizedResourceTypeModel:
		// kongPrincipalAuthorizedResource.KongPrincipalAuthorizedModelResource is populated
	case components.KongPrincipalAuthorizedResourceTypeMcp:
		// kongPrincipalAuthorizedResource.KongPrincipalAuthorizedMcpResource is populated
	case components.KongPrincipalAuthorizedResourceTypeTool:
		// kongPrincipalAuthorizedResource.KongPrincipalAuthorizedToolResource is populated
}
```
