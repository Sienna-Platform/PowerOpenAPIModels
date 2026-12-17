"""
    EnergyInputCurveEnergyInputCost

Price of the energy input. Units: per energy_input_cost_units .
"""
struct EnergyInputCurveEnergyInputCost <: OneOfAPIModel
    value::Union{Float64, ScalarTimeSeriesReference}
end
_decode(::Type{EnergyInputCurveEnergyInputCost}, value) =
    _decode(EnergyInputCurveEnergyInputCost, value, true)
function _decode(::Type{EnergyInputCurveEnergyInputCost}, value, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-51c57f44618e4da906cb.json",
            pointer="/\$defs/EnergyInputCurve/properties/energy_input_cost",
        ),
        value,
        "decoding EnergyInputCurveEnergyInputCost";
        direction=:neutral,
    )
    matches = Any[]
    if _schema_valid(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-51c57f44618e4da906cb.json",
            pointer="/\$defs/EnergyInputCurve/properties/energy_input_cost/oneOf/0",
        ),
        value;
        direction=:neutral,
    )
        try
            push!(matches, _decode_zoned(Float64, value, false))
        catch error
            error isa DecodeError || rethrow()
        end
    end
    if _schema_valid(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-51c57f44618e4da906cb.json",
            pointer="/\$defs/ScalarTimeSeriesReference",
        ),
        value;
        direction=:neutral,
    )
        try
            push!(matches, _decode_zoned(ScalarTimeSeriesReference, value, false))
        catch error
            error isa DecodeError || rethrow()
        end
    end
    length(matches) == 1 || throw(
        DecodeError(
            "oneOf value did not select exactly one variant of EnergyInputCurveEnergyInputCost",
        ),
    )
    return EnergyInputCurveEnergyInputCost(first(matches))
end
function _encode_unvalidated(value::EnergyInputCurveEnergyInputCost)
    output = _encode_unvalidated(value.value)
    return output
end
_encode(value::EnergyInputCurveEnergyInputCost) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-51c57f44618e4da906cb.json",
        pointer="/\$defs/EnergyInputCurve/properties/energy_input_cost",
    ),
    _encode_unvalidated(value),
    "encoding EnergyInputCurveEnergyInputCost";
    direction=:neutral,
)
