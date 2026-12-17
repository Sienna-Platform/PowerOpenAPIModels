# CombinedCycleAssociation

Association between a CombinedCycleBlock plant and a CT or CA unit, identifying which HRSG the unit feeds into or receives from. Each CT feeds a single HRSG, so it appears in one row per plant. A CA can receive from several HRSGs by appearing in several rows.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**`plant_id`** | **`Int64`** | ID of the parent CombinedCycleBlock supplemental attribute | [required]
**`entity_id`** | **`Int64`** | ID of the CT or CA generating unit | [required]
**`role`** | **`CombinedCycleAssociationRole`** | Role of the entity within the combined cycle block (combustion turbine input or combustion-augmented steam output) | [required]
**`hrsg_index`** | **`Int64`** | HRSG (heat recovery steam generator) index this unit is associated with | [required]
