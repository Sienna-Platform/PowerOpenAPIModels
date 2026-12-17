"""
    VSCDCControlModes

DC-side control mode of a voltage-source-converter (VSC) terminal. UNDEFINED: the input data gives no mode, and no mode-selected setpoint is required. DC_POWER: converter controls active power transferred to the DC side. DC_VOLTAGE: converter controls the DC-side voltage. DC_VOLTAGE_DROOP: P-Vdc droop, V_dc = dc_setpoint - droop_gain * P_c.
"""
struct VSCDCControlModes <: EnumAPIModel
    value::String
    function VSCDCControlModes(value::String)
        value in ("UNDEFINED", "DC_POWER", "DC_VOLTAGE", "DC_VOLTAGE_DROOP") ||
            throw(ArgumentError("invalid VSCDCControlModes value $(repr(value))"))
        return new(value)
    end
end
_decode(::Type{VSCDCControlModes}, value) = _decode(VSCDCControlModes, value, true)
function _decode(::Type{VSCDCControlModes}, value, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-ff7be472003e477ad03e.json",
            pointer="/\$defs/VSCDCControlModes",
        ),
        value,
        "decoding VSCDCControlModes";
        direction=:neutral,
    )
    return VSCDCControlModes(_decode_zoned(String, value, false))
end
function _encode_unvalidated(value::VSCDCControlModes)
    output = _encode_unvalidated(value.value)
    return output
end
_encode(value::VSCDCControlModes) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-ff7be472003e477ad03e.json",
        pointer="/\$defs/VSCDCControlModes",
    ),
    _encode_unvalidated(value),
    "encoding VSCDCControlModes";
    direction=:neutral,
)
Base.string(value::VSCDCControlModes) = string(value.value)
