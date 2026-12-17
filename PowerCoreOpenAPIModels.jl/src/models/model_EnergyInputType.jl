"""
    EnergyInputType

What an `EnergyInputCurve` takes in: `FUEL` the device burns, or `HEAT` it receives from outside, such as a steam turbine fed by a heat recovery steam generator.
"""
struct EnergyInputType <: EnumAPIModel
    value::String
    function EnergyInputType(value::String)
        value in ("FUEL", "HEAT") ||
            throw(ArgumentError("invalid EnergyInputType value $(repr(value))"))
        return new(value)
    end
end
_decode(::Type{EnergyInputType}, value) = _decode(EnergyInputType, value, true)
function _decode(::Type{EnergyInputType}, value, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-51c57f44618e4da906cb.json",
            pointer="/\$defs/EnergyInputType",
        ),
        value,
        "decoding EnergyInputType";
        direction=:neutral,
    )
    return EnergyInputType(_decode_zoned(String, value, false))
end
function _encode_unvalidated(value::EnergyInputType)
    output = _encode_unvalidated(value.value)
    return output
end
_encode(value::EnergyInputType) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-51c57f44618e4da906cb.json",
        pointer="/\$defs/EnergyInputType",
    ),
    _encode_unvalidated(value),
    "encoding EnergyInputType";
    direction=:neutral,
)
Base.string(value::EnergyInputType) = string(value.value)
