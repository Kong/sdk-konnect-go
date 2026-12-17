# CreateACLBody

An ACL carries either a definition — `effect` and its `resources` — or a raw `cedar_policy`, never both. A raw policy set is only valid without an `anchor`; an anchored ACL is always compiled from its definition. The definition form is valid with or without an `anchor`.



## Supported Types

### ACLDefinition

```go
createACLBody := components.CreateCreateACLBodyDefinition(components.ACLDefinition{/* values here */})
```

### ACLCedarBody

```go
createACLBody := components.CreateCreateACLBodyRaw(components.ACLCedarBody{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch createACLBody.Type {
	case components.CreateACLBodyTypeDefinition:
		// createACLBody.ACLDefinition is populated
	case components.CreateACLBodyTypeRaw:
		// createACLBody.ACLCedarBody is populated
}
```
