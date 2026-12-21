# AICostBudgetOverrideScopeValuePredicate

A predicate that selects the requests of one subject, group, or team.


## Fields

| Field                                                                          | Type                                                                           | Required                                                                       | Description                                                                    |
| ------------------------------------------------------------------------------ | ------------------------------------------------------------------------------ | ------------------------------------------------------------------------------ | ------------------------------------------------------------------------------ |
| `Field`                                                                        | [components.Field](../../models/components/field.md)                           | :heavy_check_mark:                                                             | The field the predicate compares.                                              |
| `Op`                                                                           | [components.Op](../../models/components/op.md)                                 | :heavy_check_mark:                                                             | Always `eq`: the predicate matches one reference.                              |
| `Value`                                                                        | `string`                                                                       | :heavy_check_mark:                                                             | The reference to match, in the form `field` names, such as `principal/{uuid}`. |