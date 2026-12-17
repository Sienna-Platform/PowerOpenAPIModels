# DuctFiring

Duct firing of one steam turbine of a combined cycle block: the extra output the turbine makes from fuel burned in the duct burners of the HRSGs that feed it, and that fuel's cost.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**`unit_id`** | **`Int64`** | ID of the steam turbine (CA) unit of the block this duct firing belongs to. | [required]
**`active_power_limits`** | **`MinMax`** | Minimum and maximum extra output of the steam turbine from duct firing. Units: MW. | [required]
**`energy_input_curve`** | **`EnergyInputCurve`** | Duct fuel against the extra output, with the fuel price. | [required]
