# EnergyInputCurve

Variable operation cost of a device in the energy it takes in, with the price of that energy. Units: x-axis per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu ; y-axis energy_input_units per hour .

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**`energy_input_cost`** | **`EnergyInputCurveEnergyInputCost`** | Price of the energy input. Units: per energy_input_cost_units . | [required]
**`energy_input_cost_units`** | **`String`** | Unit of `energy_input_cost`, per a unit of the same quantity as `energy_input_units`, such as USD/GJ for an input in MMBtu. | [required]
**`energy_input_type`** | **`Union{Absent,EnergyInputType,Nothing}`** | What an `EnergyInputCurve` takes in: `FUEL` the device burns, or `HEAT` it receives from outside, such as a steam turbine fed by a heat recovery steam generator. | [optional]
**`energy_input_units`** | **`String`** | Unit of the energy input: heat content or fuel volume. | [required]
**`power_units`** | **`UnitSystem`** | Unit basis a stored value is expressed in. COMPONENT_BASE: per-unit against a base the component records itself. NATURAL_UNITS: the quantity's own physical unit. No system-wide option: a value per-unitized against a shared base records that base on the component and rides as COMPONENT_BASE. Used in three scopes, each read against its own record rather than a document-wide table: a component's own `power_units` (against that component's `base_power`), a cost payload's own `power_units` (e.g. `CostCurve`, against the owning component's `base_power`), and a time series association's own `unit_system` (governing only that one series). | [required]
**`startup_energy_input_offtake`** | **`Union{Absent,InputOutputCurve,Nothing}`** | Energy input consumed during startup, as a curve in `energy_input_units`. | [optional]
**`value_curve`** | **`ValueCurve`** | A cost or energy input curve: function data plus a declaration of how to read its y axis. `INPUT_OUTPUT` reads y as the total `f(x)`, `INCREMENTAL` as the marginal rate `f'(x)`, and `AVERAGE_RATE` as the average `f(x)/x`; the three can express the same underlying function and are inter-convertible given `initial_input`. The `TIME_SERIES_*` variants are the time-varying equivalents. Which form to use follows the data source: bid stacks are incremental, total cost tables input-output, efficiency tables average rate. | [required]
**`variable_cost_type`** | **`String`** |  | [required]
**`vom_cost`** | **`InputOutputCurve`** | A curve whose y values are the total input `f(x)` at production level `x` — currency per hour against MW in a cost curve, energy input per hour against MW in an energy input curve. The y axis is an absolute quantity, not a rate; use `IncrementalCurve` for marginal-rate data. | [required]
