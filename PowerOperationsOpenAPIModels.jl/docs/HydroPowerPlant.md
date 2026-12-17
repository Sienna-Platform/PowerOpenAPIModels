# HydroPowerPlant

Attribute to represent hydro power plants. Shared penstocks between units are recorded as PlantAssociation rows with role='penstock'. Unit groups are recorded in the unit_group_map property instead, because their order carries meaning that association rows cannot.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**`id`** | **`Int64`** |  | [required]
**`name`** | **`String`** | Name of the hydro power plant | [required]
**`unit_group_map`** | **`Union{Absent,HydroPowerPlantUnitGroupMap,Nothing}`** | Mapping of unit groups to their units. A unit group is a set of identical units that share their reservoirs. Keys are group numbers and values are unit ids. The array order is the commitment priority, used only when the formulation enforces a commitment order. | [optional]
