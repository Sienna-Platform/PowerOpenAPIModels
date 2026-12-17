# PlantAssociation

Association between a power plant supplemental attribute and a member unit, identifying the group the unit belongs to within the plant. Covers 1-to-n cases: ThermalPowerPlant shafts, HydroPowerPlant penstocks, RenewablePowerPlant PCCs, CombinedCycleFractional exclusion groups, and HybridPowerPlant members, which share the plant's single PCC. The semantics of group_index are determined by the parent plant's type.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**`plant_id`** | **`Int64`** | ID of the parent plant supplemental attribute | [required]
**`entity_id`** | **`Int64`** | ID of the member unit (entity) of the plant: a generator, or for a HybridPowerPlant also a load or a storage unit | [required]
**`group_index`** | **`Int64`** | Group number within the plant (shaft, penstock, PCC, or exclusion group, depending on the parent plant's type). Always 1 for a HybridPowerPlant member, because the plant has one PCC. | [required]
