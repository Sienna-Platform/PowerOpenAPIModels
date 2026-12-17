"""
    CombinedCycleAssociation

Association between a CombinedCycleBlock plant and a CT or CA unit, identifying which HRSG the unit feeds into or receives from. Each CT feeds a single HRSG, so it appears in one row per plant. A CA can receive from several HRSGs by appearing in several rows.

  - `plant_id`: ID of the parent CombinedCycleBlock supplemental attribute
  - `entity_id`: ID of the CT or CA generating unit
  - `role`: Role of the entity within the combined cycle block (combustion turbine input or combustion-augmented steam output)
  - `hrsg_index`: HRSG (heat recovery steam generator) index this unit is associated with
"""
Base.@kwdef struct CombinedCycleAssociation <: APIModel
    plant_id::Int64
    entity_id::Int64
    role::CombinedCycleAssociationRole
    hrsg_index::Int64
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{CombinedCycleAssociation}, value) =
    _decode(CombinedCycleAssociation, value, true)
function _decode(::Type{CombinedCycleAssociation}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-02e8c680358dc2b2c05b.json",
            pointer="",
        ),
        _openapi_raw,
        "decoding CombinedCycleAssociation";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "CombinedCycleAssociation")
    _openapi_field_plant_id = _decode_zoned(
        Int64,
        _required(_openapi_object, "plant_id", "CombinedCycleAssociation"),
        false,
    )
    _openapi_field_entity_id = _decode_zoned(
        Int64,
        _required(_openapi_object, "entity_id", "CombinedCycleAssociation"),
        false,
    )
    _openapi_field_role = _decode_zoned(
        CombinedCycleAssociationRole,
        _required(_openapi_object, "role", "CombinedCycleAssociation"),
        false,
    )
    _openapi_field_hrsg_index = _decode_zoned(
        Int64,
        _required(_openapi_object, "hrsg_index", "CombinedCycleAssociation"),
        false,
    )
    _openapi_additional_properties = Dict{String, Any}()
    for (_openapi_key, _openapi_item) in _openapi_object
        String(_openapi_key) in ("plant_id", "entity_id", "role", "hrsg_index") && continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return CombinedCycleAssociation(;
        plant_id=_openapi_field_plant_id,
        entity_id=_openapi_field_entity_id,
        role=_openapi_field_role,
        hrsg_index=_openapi_field_hrsg_index,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::CombinedCycleAssociation)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.plant_id isa Absent ||
        (_openapi_output["plant_id"] = _encode_unvalidated(_openapi_value.plant_id))
    _openapi_value.entity_id isa Absent ||
        (_openapi_output["entity_id"] = _encode_unvalidated(_openapi_value.entity_id))
    _openapi_value.role isa Absent ||
        (_openapi_output["role"] = _encode_unvalidated(_openapi_value.role))
    _openapi_value.hrsg_index isa Absent ||
        (_openapi_output["hrsg_index"] = _encode_unvalidated(_openapi_value.hrsg_index))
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
_encode(_openapi_value::CombinedCycleAssociation) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-02e8c680358dc2b2c05b.json",
        pointer="",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding CombinedCycleAssociation";
    direction=:neutral,
)

function _form_fields(_openapi_value::CombinedCycleAssociation)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.plant_id isa Absent ||
        push!(_openapi_output, "plant_id" => _openapi_value.plant_id)
    _openapi_value.entity_id isa Absent ||
        push!(_openapi_output, "entity_id" => _openapi_value.entity_id)
    _openapi_value.role isa Absent || push!(_openapi_output, "role" => _openapi_value.role)
    _openapi_value.hrsg_index isa Absent ||
        push!(_openapi_output, "hrsg_index" => _openapi_value.hrsg_index)
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
