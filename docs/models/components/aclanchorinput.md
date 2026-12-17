# ACLAnchorInput

The principal the ACL is anchored to — or, with the id omitted, the principal type. The anchor's `type` must be the anchored principal's own type, as the identity auth API reports it. The anchor scopes the ACL: a group anchor with an id applies to every principal that is a member of it; any other anchor with an id applies to that principal. An anchor without an id applies to every principal of that type in the organization, and to nothing else.



## Supported Types

### ACLGroupAnchorInput

```go
aclAnchorInput := components.CreateACLAnchorInputGroup(components.ACLGroupAnchorInput{/* values here */})
```

### ACLUserAnchorInput

```go
aclAnchorInput := components.CreateACLAnchorInputUser(components.ACLUserAnchorInput{/* values here */})
```

### ACLAgentAnchorInput

```go
aclAnchorInput := components.CreateACLAnchorInputAgent(components.ACLAgentAnchorInput{/* values here */})
```

### ACLProjectAnchorInput

```go
aclAnchorInput := components.CreateACLAnchorInputProject(components.ACLProjectAnchorInput{/* values here */})
```

### ACLPrincipalAnchorInput

```go
aclAnchorInput := components.CreateACLAnchorInputPrincipal(components.ACLPrincipalAnchorInput{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aclAnchorInput.Type {
	case components.ACLAnchorInputTypeGroup:
		// aclAnchorInput.ACLGroupAnchorInput is populated
	case components.ACLAnchorInputTypeUser:
		// aclAnchorInput.ACLUserAnchorInput is populated
	case components.ACLAnchorInputTypeAgent:
		// aclAnchorInput.ACLAgentAnchorInput is populated
	case components.ACLAnchorInputTypeProject:
		// aclAnchorInput.ACLProjectAnchorInput is populated
	case components.ACLAnchorInputTypePrincipal:
		// aclAnchorInput.ACLPrincipalAnchorInput is populated
}
```
