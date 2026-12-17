"""
    SynchronousCondenser

A Synchronous Machine connected to the system to provide inertia or reactive power support.

  - `id`: Unique integer identifier for this component.
  - `name`: Name of the component. Components of the same type (e.g., `PowerLoad`) must have unique names, but components of different types (e.g., `PowerLoad` and `ACBus`) can have the same name.
  - `available`: Indicator of whether the component is connected and online (`true`) or disconnected, offline, or down (`false`).
  - `bus`: ID of the bus that this component is connected to.
  - `control_mode`: Synchronous condenser control mode. `FIXED` uses `reactive_power_setpoint`, `VOLTAGE` uses the `voltage_setpoint` of the regulated bus, and the reactive modes use `reactive_power_range_limits`; `UNDEFINED` uses none of them.
  - `remote_regulated_bus`: ID of the bus this condenser regulates: under `VOLTAGE`, the bus whose voltage it holds at the `voltage_setpoint` of that bus; under the reactive modes, the bus of the device whose reactive quantity it regulates. null means the bus this condenser is connected to. A value equal to `bus` is invalid.
  - `reactive_power_range_limits`: Regulated reactive-power band as a fraction of the regulated device's reactive power range, the plant, converter or FACTS device at the regulated bus; 0.2 to 0.8 means 20 to 80 percent of that device's Qmin-to-Qmax span. `null` unless `control_mode` selects it. Units: 1.
  - `reactive_power_setpoint`: Reactive power injection held when `control_mode` is `FIXED`, where it must not be null. Under `VOLTAGE` and the reactive modes the delivered reactive power is an output. `null` when the input data gives no setpoint. Units: per power_units — NATURAL_UNITS: MVAr, COMPONENT_BASE: pu .
  - `rating`: Maximum AC side output power rating of the unit. Not to be confused with base_power. Units: per power_units — NATURAL_UNITS: MVA, COMPONENT_BASE: pu .
  - `reactive_power_limits`: Minimum and maximum reactive power limits. Set to `null` if not applicable. in psy5 a required param with an option to be nothing. Units: per power_units — NATURAL_UNITS: MVAr, COMPONENT_BASE: pu .
  - `base_power`: Base power of the unit for per unitization. Units: MVA.
  - `power_units`: Unit basis for this component's power-family fields (active/reactive/apparent power, ratings, limits, ramp rates). COMPONENT_BASE: per unit on this component's own base_power. NATURAL_UNITS: the field's physical unit.
  - `active_power_losses`: Active power loss incurred by having the unit online. Units: per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu .
  - `dynamic_injector`: ID of the corresponding dynamic injection device, if any.
"""
Base.@kwdef struct SynchronousCondenser <: APIModel
    id::Int64
    name::String
    available::Bool
    bus::Int64
    control_mode::Union{Absent, Nothing, SynchronousCondenserControlMode} = ABSENT
    remote_regulated_bus::Union{Absent, Union{Int64, Nothing}} = ABSENT
    reactive_power_range_limits::Union{Absent, Union{MinMax, Nothing}} = ABSENT
    reactive_power_setpoint::Union{Float64, Nothing}
    rating::Float64
    reactive_power_limits::Union{Absent, Nothing, MinMax} = ABSENT
    base_power::Float64
    power_units::UnitSystem
    active_power_losses::Union{Absent, Float64, Nothing} = ABSENT
    dynamic_injector::Union{Absent, Union{Int64, Nothing}} = ABSENT
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{SynchronousCondenser}, value) = _decode(SynchronousCondenser, value, true)
function _decode(::Type{SynchronousCondenser}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-c0689d967861d5d01950.json",
            pointer="",
        ),
        _openapi_raw,
        "decoding SynchronousCondenser";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "SynchronousCondenser")
    _openapi_field_id = _decode_zoned(
        Int64,
        _required(_openapi_object, "id", "SynchronousCondenser"),
        false,
    )
    _openapi_field_name = _decode_zoned(
        String,
        _required(_openapi_object, "name", "SynchronousCondenser"),
        false,
    )
    _openapi_field_available = _decode_zoned(
        Bool,
        _required(_openapi_object, "available", "SynchronousCondenser"),
        false,
    )
    _openapi_field_bus = _decode_zoned(
        Int64,
        _required(_openapi_object, "bus", "SynchronousCondenser"),
        false,
    )
    _openapi_field_control_mode =
        haskey(_openapi_object, "control_mode") ?
        _decode_zoned(
            Union{Absent, Nothing, SynchronousCondenserControlMode},
            _openapi_object["control_mode"],
            false,
        ) : ABSENT
    _openapi_field_remote_regulated_bus =
        haskey(_openapi_object, "remote_regulated_bus") ?
        _decode_zoned(
            Union{Absent, Union{Int64, Nothing}},
            _openapi_object["remote_regulated_bus"],
            false,
        ) : ABSENT
    _openapi_field_reactive_power_range_limits =
        haskey(_openapi_object, "reactive_power_range_limits") ?
        _decode_zoned(
            Union{Absent, Union{MinMax, Nothing}},
            _openapi_object["reactive_power_range_limits"],
            false,
        ) : ABSENT
    _openapi_field_reactive_power_setpoint = _decode_zoned(
        Union{Float64, Nothing},
        _required(_openapi_object, "reactive_power_setpoint", "SynchronousCondenser"),
        false,
    )
    _openapi_field_rating = _decode_zoned(
        Float64,
        _required(_openapi_object, "rating", "SynchronousCondenser"),
        false,
    )
    _openapi_field_reactive_power_limits =
        haskey(_openapi_object, "reactive_power_limits") ?
        _decode_zoned(
            Union{Absent, Nothing, MinMax},
            _openapi_object["reactive_power_limits"],
            false,
        ) : ABSENT
    _openapi_field_base_power = _decode_zoned(
        Float64,
        _required(_openapi_object, "base_power", "SynchronousCondenser"),
        false,
    )
    _openapi_field_power_units = _decode_zoned(
        UnitSystem,
        _required(_openapi_object, "power_units", "SynchronousCondenser"),
        false,
    )
    _openapi_field_active_power_losses =
        haskey(_openapi_object, "active_power_losses") ?
        _decode_zoned(
            Union{Absent, Float64, Nothing},
            _openapi_object["active_power_losses"],
            false,
        ) : ABSENT
    _openapi_field_dynamic_injector =
        haskey(_openapi_object, "dynamic_injector") ?
        _decode_zoned(
            Union{Absent, Union{Int64, Nothing}},
            _openapi_object["dynamic_injector"],
            false,
        ) : ABSENT
    _openapi_additional_properties = Dict{String, Any}()
    for (_openapi_key, _openapi_item) in _openapi_object
        String(_openapi_key) in (
            "id",
            "name",
            "available",
            "bus",
            "control_mode",
            "remote_regulated_bus",
            "reactive_power_range_limits",
            "reactive_power_setpoint",
            "rating",
            "reactive_power_limits",
            "base_power",
            "power_units",
            "active_power_losses",
            "dynamic_injector",
        ) && continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return SynchronousCondenser(;
        id=_openapi_field_id,
        name=_openapi_field_name,
        available=_openapi_field_available,
        bus=_openapi_field_bus,
        control_mode=_openapi_field_control_mode,
        remote_regulated_bus=_openapi_field_remote_regulated_bus,
        reactive_power_range_limits=_openapi_field_reactive_power_range_limits,
        reactive_power_setpoint=_openapi_field_reactive_power_setpoint,
        rating=_openapi_field_rating,
        reactive_power_limits=_openapi_field_reactive_power_limits,
        base_power=_openapi_field_base_power,
        power_units=_openapi_field_power_units,
        active_power_losses=_openapi_field_active_power_losses,
        dynamic_injector=_openapi_field_dynamic_injector,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::SynchronousCondenser)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.id isa Absent ||
        (_openapi_output["id"] = _encode_unvalidated(_openapi_value.id))
    _openapi_value.name isa Absent ||
        (_openapi_output["name"] = _encode_unvalidated(_openapi_value.name))
    _openapi_value.available isa Absent ||
        (_openapi_output["available"] = _encode_unvalidated(_openapi_value.available))
    _openapi_value.bus isa Absent ||
        (_openapi_output["bus"] = _encode_unvalidated(_openapi_value.bus))
    _openapi_value.control_mode isa Absent ||
        (_openapi_output["control_mode"] = _encode_unvalidated(_openapi_value.control_mode))
    _openapi_value.remote_regulated_bus isa Absent || (
        _openapi_output["remote_regulated_bus"] =
            _encode_unvalidated(_openapi_value.remote_regulated_bus)
    )
    _openapi_value.reactive_power_range_limits isa Absent || (
        _openapi_output["reactive_power_range_limits"] =
            _encode_unvalidated(_openapi_value.reactive_power_range_limits)
    )
    _openapi_value.reactive_power_setpoint isa Absent || (
        _openapi_output["reactive_power_setpoint"] =
            _encode_unvalidated(_openapi_value.reactive_power_setpoint)
    )
    _openapi_value.rating isa Absent ||
        (_openapi_output["rating"] = _encode_unvalidated(_openapi_value.rating))
    _openapi_value.reactive_power_limits isa Absent || (
        _openapi_output["reactive_power_limits"] =
            _encode_unvalidated(_openapi_value.reactive_power_limits)
    )
    _openapi_value.base_power isa Absent ||
        (_openapi_output["base_power"] = _encode_unvalidated(_openapi_value.base_power))
    _openapi_value.power_units isa Absent ||
        (_openapi_output["power_units"] = _encode_unvalidated(_openapi_value.power_units))
    _openapi_value.active_power_losses isa Absent || (
        _openapi_output["active_power_losses"] =
            _encode_unvalidated(_openapi_value.active_power_losses)
    )
    _openapi_value.dynamic_injector isa Absent || (
        _openapi_output["dynamic_injector"] =
            _encode_unvalidated(_openapi_value.dynamic_injector)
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
_encode(_openapi_value::SynchronousCondenser) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-c0689d967861d5d01950.json",
        pointer="",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding SynchronousCondenser";
    direction=:neutral,
)

function _form_fields(_openapi_value::SynchronousCondenser)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.id isa Absent || push!(_openapi_output, "id" => _openapi_value.id)
    _openapi_value.name isa Absent || push!(_openapi_output, "name" => _openapi_value.name)
    _openapi_value.available isa Absent ||
        push!(_openapi_output, "available" => _openapi_value.available)
    _openapi_value.bus isa Absent || push!(_openapi_output, "bus" => _openapi_value.bus)
    _openapi_value.control_mode isa Absent ||
        push!(_openapi_output, "control_mode" => _openapi_value.control_mode)
    _openapi_value.remote_regulated_bus isa Absent || push!(
        _openapi_output,
        "remote_regulated_bus" => _openapi_value.remote_regulated_bus,
    )
    _openapi_value.reactive_power_range_limits isa Absent || push!(
        _openapi_output,
        "reactive_power_range_limits" => _openapi_value.reactive_power_range_limits,
    )
    _openapi_value.reactive_power_setpoint isa Absent || push!(
        _openapi_output,
        "reactive_power_setpoint" => _openapi_value.reactive_power_setpoint,
    )
    _openapi_value.rating isa Absent ||
        push!(_openapi_output, "rating" => _openapi_value.rating)
    _openapi_value.reactive_power_limits isa Absent || push!(
        _openapi_output,
        "reactive_power_limits" => _openapi_value.reactive_power_limits,
    )
    _openapi_value.base_power isa Absent ||
        push!(_openapi_output, "base_power" => _openapi_value.base_power)
    _openapi_value.power_units isa Absent ||
        push!(_openapi_output, "power_units" => _openapi_value.power_units)
    _openapi_value.active_power_losses isa Absent ||
        push!(_openapi_output, "active_power_losses" => _openapi_value.active_power_losses)
    _openapi_value.dynamic_injector isa Absent ||
        push!(_openapi_output, "dynamic_injector" => _openapi_value.dynamic_injector)
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
