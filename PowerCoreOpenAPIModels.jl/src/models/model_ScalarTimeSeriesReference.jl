"""
    ScalarTimeSeriesReference

Reference to a stored time series of a scalar value.

  - `association_id`: Store-minted id of the time series association whose values supply this value over time. Resolved against the accompanying time series store on read; minted by that store and meaningful only against it, never assigned by a document producer.
"""
Base.@kwdef struct ScalarTimeSeriesReference <: APIModel
    association_id::Int64
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{ScalarTimeSeriesReference}, value) =
    _decode(ScalarTimeSeriesReference, value, true)
function _decode(::Type{ScalarTimeSeriesReference}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-51c57f44618e4da906cb.json",
            pointer="/\$defs/ScalarTimeSeriesReference",
        ),
        _openapi_raw,
        "decoding ScalarTimeSeriesReference";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "ScalarTimeSeriesReference")
    _openapi_field_association_id = _decode_zoned(
        Int64,
        _required(_openapi_object, "association_id", "ScalarTimeSeriesReference"),
        false,
    )
    _openapi_additional_properties = Dict{String, Any}()
    for (_openapi_key, _openapi_item) in _openapi_object
        String(_openapi_key) in ("association_id",) && continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return ScalarTimeSeriesReference(;
        association_id=_openapi_field_association_id,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::ScalarTimeSeriesReference)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.association_id isa Absent || (
        _openapi_output["association_id"] =
            _encode_unvalidated(_openapi_value.association_id)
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
_encode(_openapi_value::ScalarTimeSeriesReference) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-51c57f44618e4da906cb.json",
        pointer="/\$defs/ScalarTimeSeriesReference",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding ScalarTimeSeriesReference";
    direction=:neutral,
)

function _form_fields(_openapi_value::ScalarTimeSeriesReference)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.association_id isa Absent ||
        push!(_openapi_output, "association_id" => _openapi_value.association_id)
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
