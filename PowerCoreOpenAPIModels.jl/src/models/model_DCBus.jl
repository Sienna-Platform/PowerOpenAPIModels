"""
    DCBus

A DC bus.

  - `area`: ID of the area containing the DC bus.
  - `available`: Indicator of whether the component is connected and online (`true`) or disconnected, offline, or down (`false`).
  - `base_voltage`: The base voltage. in psy5 a required param with an option to be nothing. Units: kV.
  - `id`: Unique integer identifier for this component.
  - `load_zone`: ID of the load zone containing the DC bus.
  - `name`: Name of the component. Components of the same type (e.g., `PowerLoad`) must have unique names, but components of different types (e.g., `PowerLoad` and `ACBus`) can have the same name.
  - `number`: A unique bus identification number (positive integer).
  - `voltage_limits`: Minimum and maximum DC voltage of this bus. Units: kV.
  - `voltage_setpoint`: DC voltage target for this bus: the voltage that the devices regulating this bus hold. `null` when no device regulates the DC voltage of this bus. The solved DC voltage is an output, not a field of this record. Units: kV.
"""
Base.@kwdef struct DCBus <: APIModel
    area::Union{Absent, Int64, Nothing} = ABSENT
    available::Bool
    base_voltage::Union{Absent, Float64, Nothing} = ABSENT
    id::Int64
    load_zone::Union{Absent, Int64, Nothing} = ABSENT
    name::String
    number::Float64
    voltage_limits::Union{Absent, MinMax, Nothing} = ABSENT
    voltage_setpoint::Union{Absent, Union{Float64, Nothing}} = ABSENT
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{DCBus}, value) = _decode(DCBus, value, true)
function _decode(::Type{DCBus}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-cbdff0f8dc23ca90ca1a.json",
            pointer="",
        ),
        _openapi_raw,
        "decoding DCBus";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "DCBus")
    _openapi_field_area =
        haskey(_openapi_object, "area") ?
        _decode_zoned(Union{Absent, Int64, Nothing}, _openapi_object["area"], false) :
        ABSENT
    _openapi_field_available =
        _decode_zoned(Bool, _required(_openapi_object, "available", "DCBus"), false)
    _openapi_field_base_voltage =
        haskey(_openapi_object, "base_voltage") ?
        _decode_zoned(
            Union{Absent, Float64, Nothing},
            _openapi_object["base_voltage"],
            false,
        ) : ABSENT
    _openapi_field_id =
        _decode_zoned(Int64, _required(_openapi_object, "id", "DCBus"), false)
    _openapi_field_load_zone =
        haskey(_openapi_object, "load_zone") ?
        _decode_zoned(Union{Absent, Int64, Nothing}, _openapi_object["load_zone"], false) :
        ABSENT
    _openapi_field_name =
        _decode_zoned(String, _required(_openapi_object, "name", "DCBus"), false)
    _openapi_field_number =
        _decode_zoned(Float64, _required(_openapi_object, "number", "DCBus"), false)
    _openapi_field_voltage_limits =
        haskey(_openapi_object, "voltage_limits") ?
        _decode_zoned(
            Union{Absent, MinMax, Nothing},
            _openapi_object["voltage_limits"],
            false,
        ) : ABSENT
    _openapi_field_voltage_setpoint =
        haskey(_openapi_object, "voltage_setpoint") ?
        _decode_zoned(
            Union{Absent, Union{Float64, Nothing}},
            _openapi_object["voltage_setpoint"],
            false,
        ) : ABSENT
    _openapi_additional_properties = Dict{String, Any}()
    for (_openapi_key, _openapi_item) in _openapi_object
        String(_openapi_key) in (
            "area",
            "available",
            "base_voltage",
            "id",
            "load_zone",
            "name",
            "number",
            "voltage_limits",
            "voltage_setpoint",
        ) && continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return DCBus(;
        area=_openapi_field_area,
        available=_openapi_field_available,
        base_voltage=_openapi_field_base_voltage,
        id=_openapi_field_id,
        load_zone=_openapi_field_load_zone,
        name=_openapi_field_name,
        number=_openapi_field_number,
        voltage_limits=_openapi_field_voltage_limits,
        voltage_setpoint=_openapi_field_voltage_setpoint,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::DCBus)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.area isa Absent ||
        (_openapi_output["area"] = _encode_unvalidated(_openapi_value.area))
    _openapi_value.available isa Absent ||
        (_openapi_output["available"] = _encode_unvalidated(_openapi_value.available))
    _openapi_value.base_voltage isa Absent ||
        (_openapi_output["base_voltage"] = _encode_unvalidated(_openapi_value.base_voltage))
    _openapi_value.id isa Absent ||
        (_openapi_output["id"] = _encode_unvalidated(_openapi_value.id))
    _openapi_value.load_zone isa Absent ||
        (_openapi_output["load_zone"] = _encode_unvalidated(_openapi_value.load_zone))
    _openapi_value.name isa Absent ||
        (_openapi_output["name"] = _encode_unvalidated(_openapi_value.name))
    _openapi_value.number isa Absent ||
        (_openapi_output["number"] = _encode_unvalidated(_openapi_value.number))
    _openapi_value.voltage_limits isa Absent || (
        _openapi_output["voltage_limits"] =
            _encode_unvalidated(_openapi_value.voltage_limits)
    )
    _openapi_value.voltage_setpoint isa Absent || (
        _openapi_output["voltage_setpoint"] =
            _encode_unvalidated(_openapi_value.voltage_setpoint)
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
_encode(_openapi_value::DCBus) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-cbdff0f8dc23ca90ca1a.json",
        pointer="",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding DCBus";
    direction=:neutral,
)

function _form_fields(_openapi_value::DCBus)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.area isa Absent || push!(_openapi_output, "area" => _openapi_value.area)
    _openapi_value.available isa Absent ||
        push!(_openapi_output, "available" => _openapi_value.available)
    _openapi_value.base_voltage isa Absent ||
        push!(_openapi_output, "base_voltage" => _openapi_value.base_voltage)
    _openapi_value.id isa Absent || push!(_openapi_output, "id" => _openapi_value.id)
    _openapi_value.load_zone isa Absent ||
        push!(_openapi_output, "load_zone" => _openapi_value.load_zone)
    _openapi_value.name isa Absent || push!(_openapi_output, "name" => _openapi_value.name)
    _openapi_value.number isa Absent ||
        push!(_openapi_output, "number" => _openapi_value.number)
    _openapi_value.voltage_limits isa Absent ||
        push!(_openapi_output, "voltage_limits" => _openapi_value.voltage_limits)
    _openapi_value.voltage_setpoint isa Absent ||
        push!(_openapi_output, "voltage_setpoint" => _openapi_value.voltage_setpoint)
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
