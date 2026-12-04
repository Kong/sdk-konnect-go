# AIGatewayMCPServerListenerRoute

The route of the MCP server.


## Supported Types

### AIGatewayMCPServerRouteWithMatcher

```go
aiGatewayMCPServerListenerRoute := components.CreateAIGatewayMCPServerListenerRouteAIGatewayMCPServerRouteWithMatcher(components.AIGatewayMCPServerRouteWithMatcher{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiGatewayMCPServerListenerRoute.Type {
	case components.AIGatewayMCPServerListenerRouteTypeAIGatewayMCPServerRouteWithMatcher:
		// aiGatewayMCPServerListenerRoute.AIGatewayMCPServerRouteWithMatcher is populated
}
```
