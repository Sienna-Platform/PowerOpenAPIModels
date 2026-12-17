# ProductionVariableCostCurve

Variable production cost of a device, selected by `variable_cost_type` between a curve denominated directly in currency (`COST`) and one denominated in energy input (fuel or heat) with a separate price (`ENERGY_INPUT`).

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**`value`** | **`Union{CostCurve,EnergyInputCurve}`** |  | [required]
