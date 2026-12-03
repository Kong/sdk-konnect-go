# AIGatewayMCPServerWithUpstreamConfigRoute

The route of the MCP server.


## Supported Types

### AIGatewayMCPServerRouteWithMatcher

```go
aiGatewayMCPServerWithUpstreamConfigRoute := components.CreateAIGatewayMCPServerWithUpstreamConfigRouteAIGatewayMCPServerRouteWithMatcher(components.AIGatewayMCPServerRouteWithMatcher{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiGatewayMCPServerWithUpstreamConfigRoute.Type {
	case components.AIGatewayMCPServerWithUpstreamConfigRouteTypeAIGatewayMCPServerRouteWithMatcher:
		// aiGatewayMCPServerWithUpstreamConfigRoute.AIGatewayMCPServerRouteWithMatcher is populated
}
```
