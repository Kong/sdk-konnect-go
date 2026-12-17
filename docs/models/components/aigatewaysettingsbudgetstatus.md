# AIGatewaySettingsBudgetStatus

Budget status information for the callers of the AI Gateway. When exposed, a caller can
use their own credential to read the spend recorded for them and the budgets that apply to
them. A caller can only read their own information.

**Requires a minimum runtime version of `2.4`**.


## Fields

| Field                                                                 | Type                                                                  | Required                                                              | Description                                                           | Example                                                               |
| --------------------------------------------------------------------- | --------------------------------------------------------------------- | --------------------------------------------------------------------- | --------------------------------------------------------------------- | --------------------------------------------------------------------- |
| `Exposed`                                                             | `*bool`                                                               | :heavy_minus_sign:                                                    | Whether callers can read their spend and budgets from the AI Gateway. | true                                                                  |