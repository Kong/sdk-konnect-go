# AIGatewayMCPServerListenerResponseRoute

The route of the MCP server.


## Supported Types

### AIGatewayMCPServerRouteWithMatcher

```go
aiGatewayMCPServerListenerResponseRoute := components.CreateAIGatewayMCPServerListenerResponseRouteAIGatewayMCPServerRouteWithMatcher(components.AIGatewayMCPServerRouteWithMatcher{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiGatewayMCPServerListenerResponseRoute.Type {
	case components.AIGatewayMCPServerListenerResponseRouteTypeAIGatewayMCPServerRouteWithMatcher:
		// aiGatewayMCPServerListenerResponseRoute.AIGatewayMCPServerRouteWithMatcher is populated
}
```
