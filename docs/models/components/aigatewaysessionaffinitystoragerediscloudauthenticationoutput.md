# AIGatewaySessionAffinityStorageRedisCloudAuthenticationOutput

Auth related config for connecting to a Cloud Provider's Redis instance.


## Supported Types

### AIGatewayRedisAWSAuthenticationOutput

```go
aiGatewaySessionAffinityStorageRedisCloudAuthenticationOutput := components.CreateAIGatewaySessionAffinityStorageRedisCloudAuthenticationOutputAws(components.AIGatewayRedisAWSAuthenticationOutput{/* values here */})
```

### AIGatewayRedisAzureAuthenticationOutput

```go
aiGatewaySessionAffinityStorageRedisCloudAuthenticationOutput := components.CreateAIGatewaySessionAffinityStorageRedisCloudAuthenticationOutputAzure(components.AIGatewayRedisAzureAuthenticationOutput{/* values here */})
```

### AIGatewayRedisGCPAuthenticationOutput

```go
aiGatewaySessionAffinityStorageRedisCloudAuthenticationOutput := components.CreateAIGatewaySessionAffinityStorageRedisCloudAuthenticationOutputGcp(components.AIGatewayRedisGCPAuthenticationOutput{/* values here */})
```

## Union Discrimination

Use the `Type` field to determine which variant is active, then access the corresponding field:

```go
switch aiGatewaySessionAffinityStorageRedisCloudAuthenticationOutput.Type {
	case components.AIGatewaySessionAffinityStorageRedisCloudAuthenticationOutputTypeAws:
		// aiGatewaySessionAffinityStorageRedisCloudAuthenticationOutput.AIGatewayRedisAWSAuthenticationOutput is populated
	case components.AIGatewaySessionAffinityStorageRedisCloudAuthenticationOutputTypeAzure:
		// aiGatewaySessionAffinityStorageRedisCloudAuthenticationOutput.AIGatewayRedisAzureAuthenticationOutput is populated
	case components.AIGatewaySessionAffinityStorageRedisCloudAuthenticationOutputTypeGcp:
		// aiGatewaySessionAffinityStorageRedisCloudAuthenticationOutput.AIGatewayRedisGCPAuthenticationOutput is populated
}
```
