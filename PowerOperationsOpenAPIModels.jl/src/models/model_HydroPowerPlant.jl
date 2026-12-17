"""
    HydroPowerPlant

Attribute to represent hydro power plants. Shared penstocks between units are recorded as PlantAssociation rows with role='penstock'. Unit groups are recorded in the unit_group_map property instead, because their order carries meaning that association rows cannot.

  - `name`: Name of the hydro power plant
  - `unit_group_map`: Mapping of unit groups to their units. A unit group is a set of identical units that share their reservoirs. Keys are group numbers and values are unit ids. The array order is the commitment priority, used only when the formulation enforces a commitment order.
"""
Base.@kwdef struct HydroPowerPlant <: APIModel
    id::Int64
    name::String
    unit_group_map::Union{Absent, HydroPowerPlantUnitGroupMap, Nothing} = ABSENT
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{HydroPowerPlant}, value) = _decode(HydroPowerPlant, value, true)
function _decode(::Type{HydroPowerPlant}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-e8385b2f5e82d9041be9.json",
            pointer="",
        ),
        _openapi_raw,
        "decoding HydroPowerPlant";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "HydroPowerPlant")
    _openapi_field_id =
        _decode_zoned(Int64, _required(_openapi_object, "id", "HydroPowerPlant"), false)
    _openapi_field_name =
        _decode_zoned(String, _required(_openapi_object, "name", "HydroPowerPlant"), false)
    _openapi_field_unit_group_map =
        haskey(_openapi_object, "unit_group_map") ?
        _decode_zoned(
            Union{Absent, HydroPowerPlantUnitGroupMap, Nothing},
            _openapi_object["unit_group_map"],
            false,
        ) : ABSENT
    _openapi_additional_properties = Dict{String, Any}()
    for (_openapi_key, _openapi_item) in _openapi_object
        String(_openapi_key) in ("id", "name", "unit_group_map") && continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return HydroPowerPlant(;
        id=_openapi_field_id,
        name=_openapi_field_name,
        unit_group_map=_openapi_field_unit_group_map,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::HydroPowerPlant)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.id isa Absent ||
        (_openapi_output["id"] = _encode_unvalidated(_openapi_value.id))
    _openapi_value.name isa Absent ||
        (_openapi_output["name"] = _encode_unvalidated(_openapi_value.name))
    _openapi_value.unit_group_map isa Absent || (
        _openapi_output["unit_group_map"] =
            _encode_unvalidated(_openapi_value.unit_group_map)
    )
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
_encode(_openapi_value::HydroPowerPlant) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-e8385b2f5e82d9041be9.json",
        pointer="",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding HydroPowerPlant";
    direction=:neutral,
)

function _form_fields(_openapi_value::HydroPowerPlant)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.id isa Absent || push!(_openapi_output, "id" => _openapi_value.id)
    _openapi_value.name isa Absent || push!(_openapi_output, "name" => _openapi_value.name)
    _openapi_value.unit_group_map isa Absent ||
        push!(_openapi_output, "unit_group_map" => _openapi_value.unit_group_map)
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
