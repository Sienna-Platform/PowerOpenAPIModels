# RenewableNonDispatch

A non-dispatchable (i.e., non-curtailable or must-take) renewable generator.

Its output is equal to its `max_active_power` time series by default. Example use: an aggregation of behind-the-meter distributed energy resources like rooftop solar. For curtailable or downward dispatachable generation, see `RenewableDispatch`.

Renewable generators do not have a `max_active_power` parameter, which is instead calculated when calling `get_max_active_power()`.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**`id`** | **`Int64`** | Unique integer identifier for this component. | [required]
**`name`** | **`String`** | Name of the component. Components of the same type (e.g., `PowerLoad`) must have unique names, but components of different types (e.g., `PowerLoad` and `ACBus`) can have the same name. | [required]
**`available`** | **`Bool`** | Indicator of whether the component is connected and online (`true`) or disconnected, offline, or down (`false`). | [required]
**`bus`** | **`Int64`** | ID of the bus that this component is connected to. | [required]
**`active_power_setpoint`** | **`Union{Float64,Nothing}`** | Active power dispatch setpoint. `null` when the source gives no setpoint. Units: per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu . | [required]
**`reactive_power_setpoint`** | **`Union{Float64,Nothing}`** | Reactive power setpoint of the unit. `null` when the source gives no setpoint. Units: per power_units — NATURAL_UNITS: MVAr, COMPONENT_BASE: pu . | [required]
**`rating`** | **`Float64`** | Maximum AC side output power rating of the unit. Not to be confused with base_power. Units: per power_units — NATURAL_UNITS: MVA, COMPONENT_BASE: pu . | [required]
**`prime_mover_type`** | **`PrimeMovers`** | Prime mover technology according to EIA 923. | [required]
**`power_factor_setpoint`** | **`Union{Float64,Nothing}`** | Power factor setpoint of the unit, in [0, 1]. `null` when the source gives no setpoint. Units: 1. | [required]
**`base_power`** | **`Float64`** | Base power of the unit for per unitization. Units: MVA. | [required]
**`power_units`** | **`UnitSystem`** | Unit basis for this component's power-family fields (active/reactive/apparent power, ratings, limits, ramp rates). COMPONENT_BASE: per unit on this component's own base_power. NATURAL_UNITS: the field's physical unit. | [required]
**`dynamic_injector`** | **`Union{Absent,Union{Int64,Nothing}}`** | ID of the corresponding dynamic injection device, if any. | [optional]
