# HybridPowerPlant

Attribute to represent a hybrid power plant: thermal units, loads, storage, and renewable units behind one grid interconnection. The plant has exactly one point of common coupling (PCC), at `bus`. Each member unit is recorded as a PlantAssociation row with group_index = 1. The interconnection fields describe the plant's connection to the grid at `bus`.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**`id`** | **`Int64`** |  | [required]
**`name`** | **`String`** | Name of the hybrid power plant | [required]
**`bus`** | **`Int64`** | ID of the bus at the point of interconnection of the plant with the grid. The interconnection fields apply at this bus. | [required]
**`operation_cost`** | **`Union{Absent,MarketBidCost,Nothing}`** | `MarketBidCost` of the plant when it bids as one resource at `bus`, for example a behind-the-meter plant in a market. Omit when each member unit bids on its own. A model that uses this cost decides how it relates to the member units' costs. | [optional]
**`interconnection_rating`** | **`Union{Absent,Float64,Nothing}`** | Maximum rating of the plant's interconnection with the transmission network at `bus`. Omit if not applicable. Units: MVA. | [optional]
**`input_active_power_limits`** | **`Union{Absent,MinMax,Nothing}`** | Minimum and maximum stable active power that the plant takes from the grid at the interconnection. Omit if not applicable. Units: MW. | [optional]
**`output_active_power_limits`** | **`Union{Absent,MinMax,Nothing}`** | Minimum and maximum stable active power that the plant gives to the grid at the interconnection. Omit if not applicable. Units: MW. | [optional]
**`reactive_power_limits`** | **`Union{Absent,MinMax,Nothing}`** | Minimum and maximum reactive power at the interconnection. Omit if not applicable. Units: MVAr. | [optional]
**`interconnection_efficiency`** | **`Union{Absent,InOut,Nothing}`** | Efficiency [0, 1.0] at the grid interconnection to model losses of the active power that flows `in` to and `out` of the plant at `bus`. Omit if not applicable. | [optional]
