"""
    DuctFiring

Duct firing of one steam turbine of a combined cycle block: the extra output the turbine makes from fuel burned in the duct burners of the HRSGs that feed it, and that fuel's cost.

  - `unit_id`: ID of the steam turbine (CA) unit of the block this duct firing belongs to.
  - `active_power_limits`: Minimum and maximum extra output of the steam turbine from duct firing. Units: MW.
  - `energy_input_curve`: Duct fuel against the extra output, with the fuel price.
"""
Base.@kwdef struct DuctFiring <: APIModel
    unit_id::Int64
    active_power_limits::MinMax
    energy_input_curve::EnergyInputCurve
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{DuctFiring}, value) = _decode(DuctFiring, value, true)
function _decode(::Type{DuctFiring}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-ff7be472003e477ad03e.json",
            pointer="/\$defs/DuctFiring",
        ),
        _openapi_raw,
        "decoding DuctFiring";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "DuctFiring")
    _openapi_field_unit_id =
        _decode_zoned(Int64, _required(_openapi_object, "unit_id", "DuctFiring"), false)
    _openapi_field_active_power_limits = _decode_zoned(
        MinMax,
        _required(_openapi_object, "active_power_limits", "DuctFiring"),
        false,
    )
    _openapi_field_energy_input_curve = _decode_zoned(
        EnergyInputCurve,
        _required(_openapi_object, "energy_input_curve", "DuctFiring"),
        false,
    )
    _openapi_additional_properties = Dict{String, Any}()
    for (_openapi_key, _openapi_item) in _openapi_object
        String(_openapi_key) in ("unit_id", "active_power_limits", "energy_input_curve") &&
            continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return DuctFiring(;
        unit_id=_openapi_field_unit_id,
        active_power_limits=_openapi_field_active_power_limits,
        energy_input_curve=_openapi_field_energy_input_curve,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::DuctFiring)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.unit_id isa Absent ||
        (_openapi_output["unit_id"] = _encode_unvalidated(_openapi_value.unit_id))
    _openapi_value.active_power_limits isa Absent || (
        _openapi_output["active_power_limits"] =
            _encode_unvalidated(_openapi_value.active_power_limits)
    )
    _openapi_value.energy_input_curve isa Absent || (
        _openapi_output["energy_input_curve"] =
            _encode_unvalidated(_openapi_value.energy_input_curve)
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
_encode(_openapi_value::DuctFiring) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-ff7be472003e477ad03e.json",
        pointer="/\$defs/DuctFiring",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding DuctFiring";
    direction=:neutral,
)

function _form_fields(_openapi_value::DuctFiring)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.unit_id isa Absent ||
        push!(_openapi_output, "unit_id" => _openapi_value.unit_id)
    _openapi_value.active_power_limits isa Absent ||
        push!(_openapi_output, "active_power_limits" => _openapi_value.active_power_limits)
    _openapi_value.energy_input_curve isa Absent ||
        push!(_openapi_output, "energy_input_curve" => _openapi_value.energy_input_curve)
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
