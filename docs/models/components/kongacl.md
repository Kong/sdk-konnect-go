# KongACL

An access control entry. An anchored ACL applies to the anchored principal or principal type (a group, user, agent, project, or base principal); an ACL without an anchor applies to the whole organization, with a raw ACL's coverage decided by its own `cedar_policy` text. Definition-form ACLs carry `effect` and their `resources`. Every ACL carries a `cedar_policy`: generated from the definition, or the text as submitted for a raw ACL.



## Supported Types

### KongACLDefinitionEntry

```go
kongACL := components.CreateKongACLDefinition(components.KongACLDefinitionEntry{/* values here */})
```

### KongACLCedarEntry

```go
kongACL := components.CreateKongACLRaw(components.KongACLCedarEntry{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch kongACL.Type {
	case components.KongACLTypeDefinition:
		// kongACL.KongACLDefinitionEntry is populated
	case components.KongACLTypeRaw:
		// kongACL.KongACLCedarEntry is populated
}
```
