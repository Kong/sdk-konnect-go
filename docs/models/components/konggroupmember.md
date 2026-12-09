# KongGroupMember


## Supported Types

### KongPrincipalEntityGroupMember

```go
kongGroupMember := components.CreateKongGroupMemberPrincipal(components.KongPrincipalEntityGroupMember{/* values here */})
```

### KongGroupEntityGroupMember

```go
kongGroupMember := components.CreateKongGroupMemberGroup(components.KongGroupEntityGroupMember{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch kongGroupMember.Type {
	case components.KongGroupMemberTypePrincipal:
		// kongGroupMember.KongPrincipalEntityGroupMember is populated
	case components.KongGroupMemberTypeGroup:
		// kongGroupMember.KongGroupEntityGroupMember is populated
}
```
