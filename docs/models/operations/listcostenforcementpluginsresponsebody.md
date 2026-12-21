# ListCostEnforcementPluginsResponseBody

A page of enforcement plugin installations.


## Fields

| Field                                                                                      | Type                                                                                       | Required                                                                                   | Description                                                                                |
| ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ |
| `Data`                                                                                     | [][components.AICostEnforcementPlugin](../../models/components/aicostenforcementplugin.md) | :heavy_check_mark:                                                                         | The enforcement plugin installations on this page, in `sort` order.                        |
| `Meta`                                                                                     | [components.CursorMeta](../../models/components/cursormeta.md)                             | :heavy_check_mark:                                                                         | Pagination metadata.                                                                       |