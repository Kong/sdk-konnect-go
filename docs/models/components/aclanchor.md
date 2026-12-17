# ACLAnchor

The principal the ACL is anchored to — or, with the id omitted, the principal type. The anchor's `type` must be the anchored principal's own type, as the identity auth API reports it. The anchor scopes the ACL: a group anchor with an id applies to every principal that is a member of it; any other anchor with an id applies to that principal. An anchor without an id applies to every principal of that type in the organization, and to nothing else.



## Supported Types

### ACLGroupAnchor

```go
aclAnchor := components.CreateACLAnchorGroup(components.ACLGroupAnchor{/* values here */})
```

### ACLUserAnchor

```go
aclAnchor := components.CreateACLAnchorUser(components.ACLUserAnchor{/* values here */})
```

### ACLAgentAnchor

```go
aclAnchor := components.CreateACLAnchorAgent(components.ACLAgentAnchor{/* values here */})
```

### ACLProjectAnchor

```go
aclAnchor := components.CreateACLAnchorProject(components.ACLProjectAnchor{/* values here */})
```

### ACLPrincipalAnchor

```go
aclAnchor := components.CreateACLAnchorPrincipal(components.ACLPrincipalAnchor{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aclAnchor.Type {
	case components.ACLAnchorTypeGroup:
		// aclAnchor.ACLGroupAnchor is populated
	case components.ACLAnchorTypeUser:
		// aclAnchor.ACLUserAnchor is populated
	case components.ACLAnchorTypeAgent:
		// aclAnchor.ACLAgentAnchor is populated
	case components.ACLAnchorTypeProject:
		// aclAnchor.ACLProjectAnchor is populated
	case components.ACLAnchorTypePrincipal:
		// aclAnchor.ACLPrincipalAnchor is populated
}
```
