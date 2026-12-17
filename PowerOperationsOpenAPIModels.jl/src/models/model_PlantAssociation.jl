"""
    PlantAssociation

Association between a power plant supplemental attribute and a member unit, identifying the group the unit belongs to within the plant. Covers 1-to-n cases: ThermalPowerPlant shafts, HydroPowerPlant penstocks, RenewablePowerPlant PCCs, CombinedCycleFractional exclusion groups, and HybridPowerPlant members, which share the plant's single PCC. The semantics of group_index are determined by the parent plant's type.

  - `plant_id`: ID of the parent plant supplemental attribute
  - `entity_id`: ID of the member unit (entity) of the plant: a generator, or for a HybridPowerPlant also a load or a storage unit
  - `group_index`: Group number within the plant (shaft, penstock, PCC, or exclusion group, depending on the parent plant's type). Always 1 for a HybridPowerPlant member, because the plant has one PCC.
"""
Base.@kwdef struct PlantAssociation <: APIModel
    plant_id::Int64
    entity_id::Int64
    group_index::Int64
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{PlantAssociation}, value) = _decode(PlantAssociation, value, true)
function _decode(::Type{PlantAssociation}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-8b3136b1648907a5c638.json",
            pointer="",
        ),
        _openapi_raw,
        "decoding PlantAssociation";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "PlantAssociation")
    _openapi_field_plant_id = _decode_zoned(
        Int64,
        _required(_openapi_object, "plant_id", "PlantAssociation"),
        false,
    )
    _openapi_field_entity_id = _decode_zoned(
        Int64,
        _required(_openapi_object, "entity_id", "PlantAssociation"),
        false,
    )
    _openapi_field_group_index = _decode_zoned(
        Int64,
        _required(_openapi_object, "group_index", "PlantAssociation"),
        false,
    )
    _openapi_additional_properties = Dict{String, Any}()
    for (_openapi_key, _openapi_item) in _openapi_object
        String(_openapi_key) in ("plant_id", "entity_id", "group_index") && continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return PlantAssociation(;
        plant_id=_openapi_field_plant_id,
        entity_id=_openapi_field_entity_id,
        group_index=_openapi_field_group_index,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::PlantAssociation)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.plant_id isa Absent ||
        (_openapi_output["plant_id"] = _encode_unvalidated(_openapi_value.plant_id))
    _openapi_value.entity_id isa Absent ||
        (_openapi_output["entity_id"] = _encode_unvalidated(_openapi_value.entity_id))
    _openapi_value.group_index isa Absent ||
        (_openapi_output["group_index"] = _encode_unvalidated(_openapi_value.group_index))
    for (_openapi_key, _openapi_item) in _openapi_value.additional_properties
        haskey(_openapi_output, _openapi_key) && throw(
            ArgumentError(
                "additional property conflicts with declared field: " * _openapi_key,
            ),
        )
        _openapi_output[_openapi_key] = _encode_unvalidated(_openapi_item)
    end
    return _openapi_output
end
_encode(_openapi_value::PlantAssociation) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-8b3136b1648907a5c638.json",
        pointer="",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding PlantAssociation";
    direction=:neutral,
)

function _form_fields(_openapi_value::PlantAssociation)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.plant_id isa Absent ||
        push!(_openapi_output, "plant_id" => _openapi_value.plant_id)
    _openapi_value.entity_id isa Absent ||
        push!(_openapi_output, "entity_id" => _openapi_value.entity_id)
    _openapi_value.group_index isa Absent ||
        push!(_openapi_output, "group_index" => _openapi_value.group_index)
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
