# ACLResource

A resource the ACL targets, discriminated by its `type`: a `Model` selected by model reference, or an `McpServer` selected by id with an optional tool selection.



## Supported Types

### ACLModelResource

```go
aclResource := components.CreateACLResourceModel(components.ACLModelResource{/* values here */})
```

### ACLMcpServerResource

```go
aclResource := components.CreateACLResourceMcpServer(components.ACLMcpServerResource{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aclResource.Type {
	case components.ACLResourceTypeModel:
		// aclResource.ACLModelResource is populated
	case components.ACLResourceTypeMcpServer:
		// aclResource.ACLMcpServerResource is populated
}
```
