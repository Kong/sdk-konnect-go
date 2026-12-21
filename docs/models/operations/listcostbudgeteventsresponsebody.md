# ListCostBudgetEventsResponseBody

A page of budget events.


## Fields

| Field                                                                          | Type                                                                           | Required                                                                       | Description                                                                    |
| ------------------------------------------------------------------------------ | ------------------------------------------------------------------------------ | ------------------------------------------------------------------------------ | ------------------------------------------------------------------------------ |
| `Data`                                                                         | [][components.AICostBudgetEvent](../../models/components/aicostbudgetevent.md) | :heavy_check_mark:                                                             | The budget events on this page, in `sort` order.                               |
| `Meta`                                                                         | [components.CursorMeta](../../models/components/cursormeta.md)                 | :heavy_check_mark:                                                             | Pagination metadata.                                                           |