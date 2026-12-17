# SynchronousCondenser

A Synchronous Machine connected to the system to provide inertia or reactive power support.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**`id`** | **`Int64`** | Unique integer identifier for this component. | [required]
**`name`** | **`String`** | Name of the component. Components of the same type (e.g., `PowerLoad`) must have unique names, but components of different types (e.g., `PowerLoad` and `ACBus`) can have the same name. | [required]
**`available`** | **`Bool`** | Indicator of whether the component is connected and online (`true`) or disconnected, offline, or down (`false`). | [required]
**`bus`** | **`Int64`** | ID of the bus that this component is connected to. | [required]
**`control_mode`** | **`Union{Absent,Nothing,SynchronousCondenserControlMode}`** | Synchronous condenser control mode. `FIXED` uses `reactive_power_setpoint`, `VOLTAGE` uses the `voltage_setpoint` of the regulated bus, and the reactive modes use `reactive_power_range_limits`; `UNDEFINED` uses none of them. | [optional]
**`remote_regulated_bus`** | **`Union{Absent,Union{Int64,Nothing}}`** | ID of the bus this condenser regulates: under `VOLTAGE`, the bus whose voltage it holds at the `voltage_setpoint` of that bus; under the reactive modes, the bus of the device whose reactive quantity it regulates. null means the bus this condenser is connected to. A value equal to `bus` is invalid. | [optional]
**`reactive_power_range_limits`** | **`Union{Absent,Union{MinMax,Nothing}}`** | Regulated reactive-power band as a fraction of the regulated device's reactive power range, the plant, converter or FACTS device at the regulated bus; 0.2 to 0.8 means 20 to 80 percent of that device's Qmin-to-Qmax span. `null` unless `control_mode` selects it. Units: 1. | [optional]
**`reactive_power_setpoint`** | **`Union{Float64,Nothing}`** | Reactive power injection held when `control_mode` is `FIXED`, where it must not be null. Under `VOLTAGE` and the reactive modes the delivered reactive power is an output. `null` when the input data gives no setpoint. Units: per power_units — NATURAL_UNITS: MVAr, COMPONENT_BASE: pu . | [required]
**`rating`** | **`Float64`** | Maximum AC side output power rating of the unit. Not to be confused with base_power. Units: per power_units — NATURAL_UNITS: MVA, COMPONENT_BASE: pu . | [required]
**`reactive_power_limits`** | **`Union{Absent,Nothing,MinMax}`** | Minimum and maximum reactive power limits. Set to `null` if not applicable. in psy5 a required param with an option to be nothing. Units: per power_units — NATURAL_UNITS: MVAr, COMPONENT_BASE: pu . | [optional]
**`base_power`** | **`Float64`** | Base power of the unit for per unitization. Units: MVA. | [required]
**`power_units`** | **`UnitSystem`** | Unit basis for this component's power-family fields (active/reactive/apparent power, ratings, limits, ramp rates). COMPONENT_BASE: per unit on this component's own base_power. NATURAL_UNITS: the field's physical unit. | [required]
**`active_power_losses`** | **`Union{Absent,Float64,Nothing}`** | Active power loss incurred by having the unit online. Units: per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu . | [optional]
**`dynamic_injector`** | **`Union{Absent,Union{Int64,Nothing}}`** | ID of the corresponding dynamic injection device, if any. | [optional]
