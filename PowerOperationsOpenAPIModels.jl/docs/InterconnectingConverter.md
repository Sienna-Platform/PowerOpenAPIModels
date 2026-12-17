# InterconnectingConverter

Interconnecting Power Converter (IPC) for transforming power from an ACBus to a DCBus. Voltage and voltage-droop fields are natural units only: there is no conventional DC base voltage from which to per-unitize them. `rated_dc_voltage` records the DC voltage base, so a consumer can convert the DC voltage fields to per unit.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**`id`** | **`Int64`** | Unique integer identifier for this component. | [required]
**`name`** | **`String`** | Name of the component. Components of the same type (e.g., `PowerLoad`) must have unique names, but components of different types (e.g., `PowerLoad` and `ACBus`) can have the same name. | [required]
**`available`** | **`Bool`** | Indicator of whether the component is connected and online (`true`) or disconnected, offline, or down (`false`). | [required]
**`bus`** | **`Int64`** | ID of the bus on the AC side of this converter. | [required]
**`dc_bus`** | **`Int64`** | ID of the bus on the DC side of this converter. | [required]
**`rating`** | **`Float64`** | Maximum output power rating of the converter. Units: per power_units — NATURAL_UNITS: MVA, COMPONENT_BASE: pu . | [required]
**`active_power_limits`** | **`MinMax`** | Minimum and maximum stable active power levels. Units: per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu . | [required]
**`base_power`** | **`Float64`** | Base power of the converter for per unitization. Units: MVA. | [required]
**`power_units`** | **`UnitSystem`** | Unit basis for this component's power-family fields (active/reactive/apparent power, ratings, limits, ramp rates). COMPONENT_BASE: per unit on this component's own base_power. NATURAL_UNITS: the field's physical unit. | [required]
**`reactive_power_limits`** | **`Union{Absent,MinMax,Nothing}`** | Minimum and maximum reactive power limits. Set to `null` if not applicable. Units: per power_units — NATURAL_UNITS: MVAr, COMPONENT_BASE: pu . | [optional]
**`max_dc_current`** | **`Union{Absent,Float64,Nothing}`** | Maximum stable dc current limits. 9999 means no limit. Units: kA. | [optional]
**`loss_function`** | **`Union{Absent,CurrentLossCurve,Nothing}`** | Linear or quadratic loss (power) as a function of the converter's DC current. | [optional]
**`dc_control`** | **`VSCDCControlModes`** | DC-side control mode of the converter. `UNDEFINED` when the input data gives no mode; then no mode-selected setpoint is required. Under `DC_VOLTAGE` and `DC_VOLTAGE_DROOP`, the DC voltage target is the `voltage_setpoint` of `dc_bus`. | [required]
**`ac_control`** | **`VSCACControlModes`** | AC-side control mode of the converter. `UNDEFINED` when the input data gives no mode; then no mode-selected setpoint is required. | [required]
**`dc_power_setpoint`** | **`Union{Absent,Union{Float64,Nothing}}`** | Active-power order of the converter, used when `dc_control` is `DC_POWER`; `null` otherwise. Positive means the converter supplies power to the AC network; negative means it withdraws power from it. Units: per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu . | [optional]
**`rated_dc_voltage`** | **`Union{Absent,Float64,Nothing}`** | Rated DC voltage of the converter; 0.0 means unspecified. Units: kV. | [optional]
**`reactive_power_setpoint`** | **`Union{Absent,Union{Float64,Nothing}}`** | Reactive power setpoint of the converter, injected into the AC bus. Required when `ac_control` is `AC_REACTIVE_POWER`; `null` otherwise. The solved reactive power is an output. Units: per power_units — NATURAL_UNITS: MVAr, COMPONENT_BASE: pu . | [optional]
**`power_factor_setpoint`** | **`Union{Absent,Union{Float64,Nothing}}`** | Target power factor of the converter AC injection, required when `ac_control` is `AC_POWER_FACTOR`; `null` otherwise. Units: 1. | [optional]
**`rated_ac_voltage`** | **`Union{Absent,Float64,Nothing}`** | Rated AC voltage at the converter's AC terminal; 0.0 means unspecified. Units: kV. | [optional]
**`dc_voltage_droop`** | **`Union{Absent,Float64,Nothing}`** | DC-voltage droop gain on the converter, used when `dc_control` is `DC_VOLTAGE_DROOP`: `V_dc = V_set - dc_voltage_droop * P_c`, where `V_set` is the `voltage_setpoint` of `dc_bus`, with `V_dc` and `V_set` in kV and `P_c` in MW regardless of `power_units`. A value of 0.0 disables droop. Units: kV/MW. | [optional]
**`remote_regulated_bus`** | **`Union{Absent,Union{Int64,Nothing}}`** | ID of the AC bus whose voltage the converter regulates when `ac_control` is `AC_VOLTAGE`, to the `voltage_setpoint` of that bus; null regulates the converter's own AC bus. A value equal to `bus` is invalid. | [optional]
**`power_factor_weighting_fraction`** | **`Union{Absent,Float64,Nothing}`** | Power weighting factor fraction used in reducing the active power order and either the reactive power order when the converter rating is violated. When is 0.0, only the active power is reduced; when is 1.0, only the reactive power is reduced; otherwise, a weighted reduction of both active and reactive power is applied. Units: 1. | [optional]
**`voltage_limits`** | **`Union{Absent,MinMax,Nothing}`** | Minimum and maximum voltage at the DC bus. Units: kV. | [optional]
**`dynamic_injector`** | **`Union{Absent,Union{Int64,Nothing}}`** | ID of the corresponding dynamic injection device, if any. | [optional]
