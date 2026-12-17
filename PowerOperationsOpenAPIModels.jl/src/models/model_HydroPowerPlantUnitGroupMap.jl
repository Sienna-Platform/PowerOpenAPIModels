"""
    HydroPowerPlantUnitGroupMap

Unit groups of a hydro power plant. A unit group is a set of identical units that share their reservoirs. Keys are group numbers and values are unit ids. The array order is the commitment priority, used only when the formulation enforces a commitment order.
"""
Base.@kwdef struct HydroPowerPlantUnitGroupMap <: APIModel
    additional_properties::Dict{String, Vector{Int64}} = Dict{String, Vector{Int64}}()
end
_decode(::Type{HydroPowerPlantUnitGroupMap}, value) =
    _decode(HydroPowerPlantUnitGroupMap, value, true)
function _decode(::Type{HydroPowerPlantUnitGroupMap}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-e8385b2f5e82d9041be9.json",
            pointer="/\$defs/HydroPowerPlantUnitGroupMap",
        ),
        _openapi_raw,
        "decoding HydroPowerPlantUnitGroupMap";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "HydroPowerPlantUnitGroupMap")
    _openapi_additional_properties = Dict{String, Vector{Int64}}()
    for (_openapi_key, _openapi_item) in _openapi_object
        String(_openapi_key) in () && continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Vector{Int64}, _openapi_item, false)
    end
    return HydroPowerPlantUnitGroupMap(;
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::HydroPowerPlantUnitGroupMap)
    _openapi_output = JSON.Object{String, Any}()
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
_encode(_openapi_value::HydroPowerPlantUnitGroupMap) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-e8385b2f5e82d9041be9.json",
        pointer="/\$defs/HydroPowerPlantUnitGroupMap",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding HydroPowerPlantUnitGroupMap";
    direction=:neutral,
)

function _form_fields(_openapi_value::HydroPowerPlantUnitGroupMap)
    _openapi_output = Pair{String, Any}[]
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
