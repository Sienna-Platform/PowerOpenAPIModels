"""
    AreaInterchange

Flow exchanged between Areas. This Interchange is agnostic to the lines connecting the areas. It does not substitute Interface which is the total flow across a group of lines.

  - `id`: Unique integer identifier for this component.
  - `name`: Name of the component. Components of the same type (e.g., `PowerLoad`) must have unique names, but components of different types (e.g., `PowerLoad` and `ACBus`) can have the same name.
  - `available`: Indicator of whether the component is connected and online (`true`) or disconnected, offline, or down (`false`).
  - `scheduled_transfer`: Scheduled active power transfer from `from_area` to `to_area`. It is a schedule, not a solved flow. Units: per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu .
  - `from_area`: Area from which the power is extracted.
  - `to_area`: Area to which the power is injected.
  - `flow_limits`: Max flow between the areas. It ignores lines and other branches totals. Units: per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu .
  - `base_power`: System base power for per-unitization of this component's per-unit fields, recorded per component in lieu of a system-level table. Units: MVA.
  - `power_units`: Unit basis for this component's power-family fields (active/reactive/apparent power, ratings, limits, ramp rates). COMPONENT_BASE: per unit on this component's own base_power. NATURAL_UNITS: the field's physical unit.
"""
Base.@kwdef struct AreaInterchange <: APIModel
    id::Int64
    name::String
    available::Bool
    scheduled_transfer::Float64
    from_area::Int64
    to_area::Int64
    flow_limits::FromToToFrom
    base_power::Float64
    power_units::UnitSystem
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{AreaInterchange}, value) = _decode(AreaInterchange, value, true)
function _decode(::Type{AreaInterchange}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-9fdbfdaba1b3751c0485.json",
            pointer="",
        ),
        _openapi_raw,
        "decoding AreaInterchange";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "AreaInterchange")
    _openapi_field_id =
        _decode_zoned(Int64, _required(_openapi_object, "id", "AreaInterchange"), false)
    _openapi_field_name =
        _decode_zoned(String, _required(_openapi_object, "name", "AreaInterchange"), false)
    _openapi_field_available = _decode_zoned(
        Bool,
        _required(_openapi_object, "available", "AreaInterchange"),
        false,
    )
    _openapi_field_scheduled_transfer = _decode_zoned(
        Float64,
        _required(_openapi_object, "scheduled_transfer", "AreaInterchange"),
        false,
    )
    _openapi_field_from_area = _decode_zoned(
        Int64,
        _required(_openapi_object, "from_area", "AreaInterchange"),
        false,
    )
    _openapi_field_to_area = _decode_zoned(
        Int64,
        _required(_openapi_object, "to_area", "AreaInterchange"),
        false,
    )
    _openapi_field_flow_limits = _decode_zoned(
        FromToToFrom,
        _required(_openapi_object, "flow_limits", "AreaInterchange"),
        false,
    )
    _openapi_field_base_power = _decode_zoned(
        Float64,
        _required(_openapi_object, "base_power", "AreaInterchange"),
        false,
    )
    _openapi_field_power_units = _decode_zoned(
        UnitSystem,
        _required(_openapi_object, "power_units", "AreaInterchange"),
        false,
    )
    _openapi_additional_properties = Dict{String, Any}()
    for (_openapi_key, _openapi_item) in _openapi_object
        String(_openapi_key) in (
            "id",
            "name",
            "available",
            "scheduled_transfer",
            "from_area",
            "to_area",
            "flow_limits",
            "base_power",
            "power_units",
        ) && continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return AreaInterchange(;
        id=_openapi_field_id,
        name=_openapi_field_name,
        available=_openapi_field_available,
        scheduled_transfer=_openapi_field_scheduled_transfer,
        from_area=_openapi_field_from_area,
        to_area=_openapi_field_to_area,
        flow_limits=_openapi_field_flow_limits,
        base_power=_openapi_field_base_power,
        power_units=_openapi_field_power_units,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::AreaInterchange)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.id isa Absent ||
        (_openapi_output["id"] = _encode_unvalidated(_openapi_value.id))
    _openapi_value.name isa Absent ||
        (_openapi_output["name"] = _encode_unvalidated(_openapi_value.name))
    _openapi_value.available isa Absent ||
        (_openapi_output["available"] = _encode_unvalidated(_openapi_value.available))
    _openapi_value.scheduled_transfer isa Absent || (
        _openapi_output["scheduled_transfer"] =
            _encode_unvalidated(_openapi_value.scheduled_transfer)
    )
    _openapi_value.from_area isa Absent ||
        (_openapi_output["from_area"] = _encode_unvalidated(_openapi_value.from_area))
    _openapi_value.to_area isa Absent ||
        (_openapi_output["to_area"] = _encode_unvalidated(_openapi_value.to_area))
    _openapi_value.flow_limits isa Absent ||
        (_openapi_output["flow_limits"] = _encode_unvalidated(_openapi_value.flow_limits))
    _openapi_value.base_power isa Absent ||
        (_openapi_output["base_power"] = _encode_unvalidated(_openapi_value.base_power))
    _openapi_value.power_units isa Absent ||
        (_openapi_output["power_units"] = _encode_unvalidated(_openapi_value.power_units))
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
_encode(_openapi_value::AreaInterchange) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-9fdbfdaba1b3751c0485.json",
        pointer="",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding AreaInterchange";
    direction=:neutral,
)

function _form_fields(_openapi_value::AreaInterchange)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.id isa Absent || push!(_openapi_output, "id" => _openapi_value.id)
    _openapi_value.name isa Absent || push!(_openapi_output, "name" => _openapi_value.name)
    _openapi_value.available isa Absent ||
        push!(_openapi_output, "available" => _openapi_value.available)
    _openapi_value.scheduled_transfer isa Absent ||
        push!(_openapi_output, "scheduled_transfer" => _openapi_value.scheduled_transfer)
    _openapi_value.from_area isa Absent ||
        push!(_openapi_output, "from_area" => _openapi_value.from_area)
    _openapi_value.to_area isa Absent ||
        push!(_openapi_output, "to_area" => _openapi_value.to_area)
    _openapi_value.flow_limits isa Absent ||
        push!(_openapi_output, "flow_limits" => _openapi_value.flow_limits)
    _openapi_value.base_power isa Absent ||
        push!(_openapi_output, "base_power" => _openapi_value.base_power)
    _openapi_value.power_units isa Absent ||
        push!(_openapi_output, "power_units" => _openapi_value.power_units)
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
