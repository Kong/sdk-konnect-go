# ListCostBudgetBlocksResponseBody

A page of budget blocks.


## Fields

| Field                                                                                        | Type                                                                                         | Required                                                                                     | Description                                                                                  |
| -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| `Data`                                                                                       | [][operations.ListCostBudgetBlocksData](../../models/operations/listcostbudgetblocksdata.md) | :heavy_check_mark:                                                                           | The budget blocks on this page, in `sort` order.                                             |
| `Meta`                                                                                       | [components.CursorMeta](../../models/components/cursormeta.md)                               | :heavy_check_mark:                                                                           | Pagination metadata.                                                                         |