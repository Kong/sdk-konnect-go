# AIGatewayMCPServerUpstreamServerConfigRoute

The route of the MCP server.


## Supported Types

### AIGatewayMCPServerRouteWithMatcher

```go
aiGatewayMCPServerUpstreamServerConfigRoute := components.CreateAIGatewayMCPServerUpstreamServerConfigRouteAIGatewayMCPServerRouteWithMatcher(components.AIGatewayMCPServerRouteWithMatcher{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiGatewayMCPServerUpstreamServerConfigRoute.Type {
	case components.AIGatewayMCPServerUpstreamServerConfigRouteTypeAIGatewayMCPServerRouteWithMatcher:
		// aiGatewayMCPServerUpstreamServerConfigRoute.AIGatewayMCPServerRouteWithMatcher is populated
}
```
