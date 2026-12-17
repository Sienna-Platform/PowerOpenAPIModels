"""
    SynchronousCondenserControlMode

Control mode of a synchronous condenser. `UNDEFINED` leaves the mode unspecified; `FIXED` holds the reactive power at `reactive_power_setpoint`. `VOLTAGE` holds the voltage magnitude of the regulated bus at the `voltage_setpoint` of that bus. `REACTIVE_PLANT`, `REACTIVE_VSC` and `REACTIVE_FACTS` regulate a plant's, a voltage-source-converter terminal's, or a FACTS device's reactive quantity at the regulated bus and use `reactive_power_range_limits`.
"""
struct SynchronousCondenserControlMode <: EnumAPIModel
    value::String
    function SynchronousCondenserControlMode(value::String)
        value in (
            "UNDEFINED",
            "FIXED",
            "VOLTAGE",
            "REACTIVE_PLANT",
            "REACTIVE_VSC",
            "REACTIVE_FACTS",
        ) || throw(
            ArgumentError("invalid SynchronousCondenserControlMode value $(repr(value))"),
        )
        return new(value)
    end
end
_decode(::Type{SynchronousCondenserControlMode}, value) =
    _decode(SynchronousCondenserControlMode, value, true)
function _decode(::Type{SynchronousCondenserControlMode}, value, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-ff7be472003e477ad03e.json",
            pointer="/\$defs/SynchronousCondenserControlMode",
        ),
        value,
        "decoding SynchronousCondenserControlMode";
        direction=:neutral,
    )
    return SynchronousCondenserControlMode(_decode_zoned(String, value, false))
end
function _encode_unvalidated(value::SynchronousCondenserControlMode)
    output = _encode_unvalidated(value.value)
    return output
end
_encode(value::SynchronousCondenserControlMode) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-ff7be472003e477ad03e.json",
        pointer="/\$defs/SynchronousCondenserControlMode",
    ),
    _encode_unvalidated(value),
    "encoding SynchronousCondenserControlMode";
    direction=:neutral,
)
Base.string(value::SynchronousCondenserControlMode) = string(value.value)
