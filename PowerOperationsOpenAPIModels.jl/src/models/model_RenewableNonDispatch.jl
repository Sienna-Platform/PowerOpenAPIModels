"""
    RenewableNonDispatch

A non-dispatchable (i.e., non-curtailable or must-take) renewable generator.

Its output is equal to its `max_active_power` time series by default. Example use: an aggregation of behind-the-meter distributed energy resources like rooftop solar. For curtailable or downward dispatachable generation, see `RenewableDispatch`.

Renewable generators do not have a `max_active_power` parameter, which is instead calculated when calling `get_max_active_power()`.

  - `id`: Unique integer identifier for this component.
  - `name`: Name of the component. Components of the same type (e.g., `PowerLoad`) must have unique names, but components of different types (e.g., `PowerLoad` and `ACBus`) can have the same name.
  - `available`: Indicator of whether the component is connected and online (`true`) or disconnected, offline, or down (`false`).
  - `bus`: ID of the bus that this component is connected to.
  - `active_power_setpoint`: Active power dispatch setpoint. `null` when the source gives no setpoint. Units: per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu .
  - `reactive_power_setpoint`: Reactive power setpoint of the unit. `null` when the source gives no setpoint. Units: per power_units — NATURAL_UNITS: MVAr, COMPONENT_BASE: pu .
  - `rating`: Maximum AC side output power rating of the unit. Not to be confused with base_power. Units: per power_units — NATURAL_UNITS: MVA, COMPONENT_BASE: pu .
  - `prime_mover_type`: Prime mover technology according to EIA 923.
  - `power_factor_setpoint`: Power factor setpoint of the unit, in [0, 1]. `null` when the source gives no setpoint. Units: 1.
  - `base_power`: Base power of the unit for per unitization. Units: MVA.
  - `power_units`: Unit basis for this component's power-family fields (active/reactive/apparent power, ratings, limits, ramp rates). COMPONENT_BASE: per unit on this component's own base_power. NATURAL_UNITS: the field's physical unit.
  - `dynamic_injector`: ID of the corresponding dynamic injection device, if any.
"""
Base.@kwdef struct RenewableNonDispatch <: APIModel
    id::Int64
    name::String
    available::Bool
    bus::Int64
    active_power_setpoint::Union{Float64, Nothing}
    reactive_power_setpoint::Union{Float64, Nothing}
    rating::Float64
    prime_mover_type::PrimeMovers
    power_factor_setpoint::Union{Float64, Nothing}
    base_power::Float64
    power_units::UnitSystem
    dynamic_injector::Union{Absent, Union{Int64, Nothing}} = ABSENT
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{RenewableNonDispatch}, value) = _decode(RenewableNonDispatch, value, true)
function _decode(::Type{RenewableNonDispatch}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-64d27c715ccb2acb3e98.json",
            pointer="",
        ),
        _openapi_raw,
        "decoding RenewableNonDispatch";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "RenewableNonDispatch")
    _openapi_field_id = _decode_zoned(
        Int64,
        _required(_openapi_object, "id", "RenewableNonDispatch"),
        false,
    )
    _openapi_field_name = _decode_zoned(
        String,
        _required(_openapi_object, "name", "RenewableNonDispatch"),
        false,
    )
    _openapi_field_available = _decode_zoned(
        Bool,
        _required(_openapi_object, "available", "RenewableNonDispatch"),
        false,
    )
    _openapi_field_bus = _decode_zoned(
        Int64,
        _required(_openapi_object, "bus", "RenewableNonDispatch"),
        false,
    )
    _openapi_field_active_power_setpoint = _decode_zoned(
        Union{Float64, Nothing},
        _required(_openapi_object, "active_power_setpoint", "RenewableNonDispatch"),
        false,
    )
    _openapi_field_reactive_power_setpoint = _decode_zoned(
        Union{Float64, Nothing},
        _required(_openapi_object, "reactive_power_setpoint", "RenewableNonDispatch"),
        false,
    )
    _openapi_field_rating = _decode_zoned(
        Float64,
        _required(_openapi_object, "rating", "RenewableNonDispatch"),
        false,
    )
    _openapi_field_prime_mover_type = _decode_zoned(
        PrimeMovers,
        _required(_openapi_object, "prime_mover_type", "RenewableNonDispatch"),
        false,
    )
    _openapi_field_power_factor_setpoint = _decode_zoned(
        Union{Float64, Nothing},
        _required(_openapi_object, "power_factor_setpoint", "RenewableNonDispatch"),
        false,
    )
    _openapi_field_base_power = _decode_zoned(
        Float64,
        _required(_openapi_object, "base_power", "RenewableNonDispatch"),
        false,
    )
    _openapi_field_power_units = _decode_zoned(
        UnitSystem,
        _required(_openapi_object, "power_units", "RenewableNonDispatch"),
        false,
    )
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
            "active_power_setpoint",
            "reactive_power_setpoint",
            "rating",
            "prime_mover_type",
            "power_factor_setpoint",
            "base_power",
            "power_units",
            "dynamic_injector",
        ) && continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return RenewableNonDispatch(;
        id=_openapi_field_id,
        name=_openapi_field_name,
        available=_openapi_field_available,
        bus=_openapi_field_bus,
        active_power_setpoint=_openapi_field_active_power_setpoint,
        reactive_power_setpoint=_openapi_field_reactive_power_setpoint,
        rating=_openapi_field_rating,
        prime_mover_type=_openapi_field_prime_mover_type,
        power_factor_setpoint=_openapi_field_power_factor_setpoint,
        base_power=_openapi_field_base_power,
        power_units=_openapi_field_power_units,
        dynamic_injector=_openapi_field_dynamic_injector,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::RenewableNonDispatch)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.id isa Absent ||
        (_openapi_output["id"] = _encode_unvalidated(_openapi_value.id))
    _openapi_value.name isa Absent ||
        (_openapi_output["name"] = _encode_unvalidated(_openapi_value.name))
    _openapi_value.available isa Absent ||
        (_openapi_output["available"] = _encode_unvalidated(_openapi_value.available))
    _openapi_value.bus isa Absent ||
        (_openapi_output["bus"] = _encode_unvalidated(_openapi_value.bus))
    _openapi_value.active_power_setpoint isa Absent || (
        _openapi_output["active_power_setpoint"] =
            _encode_unvalidated(_openapi_value.active_power_setpoint)
    )
    _openapi_value.reactive_power_setpoint isa Absent || (
        _openapi_output["reactive_power_setpoint"] =
            _encode_unvalidated(_openapi_value.reactive_power_setpoint)
    )
    _openapi_value.rating isa Absent ||
        (_openapi_output["rating"] = _encode_unvalidated(_openapi_value.rating))
    _openapi_value.prime_mover_type isa Absent || (
        _openapi_output["prime_mover_type"] =
            _encode_unvalidated(_openapi_value.prime_mover_type)
    )
    _openapi_value.power_factor_setpoint isa Absent || (
        _openapi_output["power_factor_setpoint"] =
            _encode_unvalidated(_openapi_value.power_factor_setpoint)
    )
    _openapi_value.base_power isa Absent ||
        (_openapi_output["base_power"] = _encode_unvalidated(_openapi_value.base_power))
    _openapi_value.power_units isa Absent ||
        (_openapi_output["power_units"] = _encode_unvalidated(_openapi_value.power_units))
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
_encode(_openapi_value::RenewableNonDispatch) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-64d27c715ccb2acb3e98.json",
        pointer="",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding RenewableNonDispatch";
    direction=:neutral,
)

function _form_fields(_openapi_value::RenewableNonDispatch)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.id isa Absent || push!(_openapi_output, "id" => _openapi_value.id)
    _openapi_value.name isa Absent || push!(_openapi_output, "name" => _openapi_value.name)
    _openapi_value.available isa Absent ||
        push!(_openapi_output, "available" => _openapi_value.available)
    _openapi_value.bus isa Absent || push!(_openapi_output, "bus" => _openapi_value.bus)
    _openapi_value.active_power_setpoint isa Absent || push!(
        _openapi_output,
        "active_power_setpoint" => _openapi_value.active_power_setpoint,
    )
    _openapi_value.reactive_power_setpoint isa Absent || push!(
        _openapi_output,
        "reactive_power_setpoint" => _openapi_value.reactive_power_setpoint,
    )
    _openapi_value.rating isa Absent ||
        push!(_openapi_output, "rating" => _openapi_value.rating)
    _openapi_value.prime_mover_type isa Absent ||
        push!(_openapi_output, "prime_mover_type" => _openapi_value.prime_mover_type)
    _openapi_value.power_factor_setpoint isa Absent || push!(
        _openapi_output,
        "power_factor_setpoint" => _openapi_value.power_factor_setpoint,
    )
    _openapi_value.base_power isa Absent ||
        push!(_openapi_output, "base_power" => _openapi_value.base_power)
    _openapi_value.power_units isa Absent ||
        push!(_openapi_output, "power_units" => _openapi_value.power_units)
    _openapi_value.dynamic_injector isa Absent ||
        push!(_openapi_output, "dynamic_injector" => _openapi_value.dynamic_injector)
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
