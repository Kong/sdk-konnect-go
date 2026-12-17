# ReplaceACLBody

An ACL carries either a definition — `effect` and its `resources` — or a raw `cedar_policy`, never both. A raw policy set is only valid without an `anchor`; an anchored ACL is always compiled from its definition. The definition form is valid with or without an `anchor`. All fields must be specified; any omitted optional fields will be reset to their defaults.



## Supported Types

### ACLDefinition

```go
replaceACLBody := components.CreateReplaceACLBodyDefinition(components.ACLDefinition{/* values here */})
```

### ACLCedarBody

```go
replaceACLBody := components.CreateReplaceACLBodyRaw(components.ACLCedarBody{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch replaceACLBody.Type {
	case components.ReplaceACLBodyTypeDefinition:
		// replaceACLBody.ACLDefinition is populated
	case components.ReplaceACLBodyTypeRaw:
		// replaceACLBody.ACLCedarBody is populated
}
```
