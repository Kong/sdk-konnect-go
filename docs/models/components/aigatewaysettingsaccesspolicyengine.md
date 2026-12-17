# AIGatewaySettingsAccessPolicyEngine

The access policy engine for all traffic of the AI Gateway. When enabled, the access
policies of the organization are evaluated on every request of the AI Gateway.

**Requires a minimum runtime version of `2.4`**.


## Fields

| Field                                                   | Type                                                    | Required                                                | Description                                             | Example                                                 |
| ------------------------------------------------------- | ------------------------------------------------------- | ------------------------------------------------------- | ------------------------------------------------------- | ------------------------------------------------------- |
| `Enabled`                                               | `*bool`                                                 | :heavy_minus_sign:                                      | Whether access policies are evaluated on every request. | true                                                    |