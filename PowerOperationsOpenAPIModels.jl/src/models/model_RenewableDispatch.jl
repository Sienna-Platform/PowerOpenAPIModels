"""
    RenewableDispatch

A renewable (e.g., wind or solar) generator whose output can be curtailed to satisfy power system constraints.

These generators can also participate in reserves markets, including upwards reserves by proactively curtailing some available power (based on its `max_active_power` time series). Example uses include: a utility-scale wind or solar generator whose PPA allows curtailment. For non-curtailable or must-take renewables, see `RenewableNonDispatch`.

Renewable generators do not have a `max_active_power` parameter, which is instead calculated when calling `get_max_active_power()`.

  - `id`: Unique integer identifier for this component.
  - `name`: Name of the component. Components of the same type (e.g., `PowerLoad`) must have unique names, but components of different types (e.g., `PowerLoad` and `ACBus`) can have the same name.
  - `available`: Indicator of whether the component is connected and online (`true`) or disconnected, offline, or down (`false`).
  - `bus`: ID of the bus that this component is connected to.
  - `remote_regulated_bus`: ID of the bus whose voltage this device regulates, to the `voltage_setpoint` of that bus, while the device regulates voltage; null regulates the bus this device is connected to. A value equal to `bus` is invalid.
  - `active_power_setpoint`: Active power dispatch setpoint. `null` when the source gives no setpoint. Units: per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu .
  - `reactive_power_setpoint`: Reactive power setpoint of the unit. `null` when the source gives no setpoint. Units: per power_units — NATURAL_UNITS: MVAr, COMPONENT_BASE: pu .
  - `rating`: Maximum AC side output power rating of the unit. Not to be confused with base_power. Units: per power_units — NATURAL_UNITS: MVA, COMPONENT_BASE: pu .
  - `prime_mover_type`: Prime mover technology according to EIA 923.
  - `reactive_power_limits`: Minimum and maximum reactive power limits, used in some production cost model simulations and in power flow if the unit is connected to a `PV` bus. Set to `null` if not applicable. Units: per power_units — NATURAL_UNITS: MVAr, COMPONENT_BASE: pu .
  - `power_factor_setpoint`: Power factor setpoint of the unit, in [0, 1]. `null` when the source gives no setpoint. Units: 1.
  - `operation_cost`: Operating cost of generation. or MarketBidCost
  - `base_power`: Base power of the unit for per unitization. Units: MVA.
  - `power_units`: Unit basis for this component's power-family fields (active/reactive/apparent power, ratings, limits, ramp rates). COMPONENT_BASE: per unit on this component's own base_power. NATURAL_UNITS: the field's physical unit.
  - `dynamic_injector`: ID of the corresponding dynamic injection device, if any.
"""
Base.@kwdef struct RenewableDispatch <: APIModel
    id::Int64
    name::String
    available::Bool
    bus::Int64
    remote_regulated_bus::Union{Absent, Union{Int64, Nothing}} = ABSENT
    active_power_setpoint::Union{Float64, Nothing}
    reactive_power_setpoint::Union{Float64, Nothing}
    rating::Float64
    prime_mover_type::PrimeMovers
    reactive_power_limits::Union{Absent, Nothing, MinMax} = ABSENT
    power_factor_setpoint::Union{Float64, Nothing}
    operation_cost::RenewableDispatchOperationCost
    base_power::Float64
    power_units::UnitSystem
    dynamic_injector::Union{Absent, Union{Int64, Nothing}} = ABSENT
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{RenewableDispatch}, value) = _decode(RenewableDispatch, value, true)
function _decode(::Type{RenewableDispatch}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-2a596c7ad88e57b60d9e.json",
            pointer="",
        ),
        _openapi_raw,
        "decoding RenewableDispatch";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "RenewableDispatch")
    _openapi_field_id =
        _decode_zoned(Int64, _required(_openapi_object, "id", "RenewableDispatch"), false)
    _openapi_field_name = _decode_zoned(
        String,
        _required(_openapi_object, "name", "RenewableDispatch"),
        false,
    )
    _openapi_field_available = _decode_zoned(
        Bool,
        _required(_openapi_object, "available", "RenewableDispatch"),
        false,
    )
    _openapi_field_bus =
        _decode_zoned(Int64, _required(_openapi_object, "bus", "RenewableDispatch"), false)
    _openapi_field_remote_regulated_bus =
        haskey(_openapi_object, "remote_regulated_bus") ?
        _decode_zoned(
            Union{Absent, Union{Int64, Nothing}},
            _openapi_object["remote_regulated_bus"],
            false,
        ) : ABSENT
    _openapi_field_active_power_setpoint = _decode_zoned(
        Union{Float64, Nothing},
        _required(_openapi_object, "active_power_setpoint", "RenewableDispatch"),
        false,
    )
    _openapi_field_reactive_power_setpoint = _decode_zoned(
        Union{Float64, Nothing},
        _required(_openapi_object, "reactive_power_setpoint", "RenewableDispatch"),
        false,
    )
    _openapi_field_rating = _decode_zoned(
        Float64,
        _required(_openapi_object, "rating", "RenewableDispatch"),
        false,
    )
    _openapi_field_prime_mover_type = _decode_zoned(
        PrimeMovers,
        _required(_openapi_object, "prime_mover_type", "RenewableDispatch"),
        false,
    )
    _openapi_field_reactive_power_limits =
        haskey(_openapi_object, "reactive_power_limits") ?
        _decode_zoned(
            Union{Absent, Nothing, MinMax},
            _openapi_object["reactive_power_limits"],
            false,
        ) : ABSENT
    _openapi_field_power_factor_setpoint = _decode_zoned(
        Union{Float64, Nothing},
        _required(_openapi_object, "power_factor_setpoint", "RenewableDispatch"),
        false,
    )
    _openapi_field_operation_cost = _decode_zoned(
        RenewableDispatchOperationCost,
        _required(_openapi_object, "operation_cost", "RenewableDispatch"),
        false,
    )
    _openapi_field_base_power = _decode_zoned(
        Float64,
        _required(_openapi_object, "base_power", "RenewableDispatch"),
        false,
    )
    _openapi_field_power_units = _decode_zoned(
        UnitSystem,
        _required(_openapi_object, "power_units", "RenewableDispatch"),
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
            "remote_regulated_bus",
            "active_power_setpoint",
            "reactive_power_setpoint",
            "rating",
            "prime_mover_type",
            "reactive_power_limits",
            "power_factor_setpoint",
            "operation_cost",
            "base_power",
            "power_units",
            "dynamic_injector",
        ) && continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return RenewableDispatch(;
        id=_openapi_field_id,
        name=_openapi_field_name,
        available=_openapi_field_available,
        bus=_openapi_field_bus,
        remote_regulated_bus=_openapi_field_remote_regulated_bus,
        active_power_setpoint=_openapi_field_active_power_setpoint,
        reactive_power_setpoint=_openapi_field_reactive_power_setpoint,
        rating=_openapi_field_rating,
        prime_mover_type=_openapi_field_prime_mover_type,
        reactive_power_limits=_openapi_field_reactive_power_limits,
        power_factor_setpoint=_openapi_field_power_factor_setpoint,
        operation_cost=_openapi_field_operation_cost,
        base_power=_openapi_field_base_power,
        power_units=_openapi_field_power_units,
        dynamic_injector=_openapi_field_dynamic_injector,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::RenewableDispatch)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.id isa Absent ||
        (_openapi_output["id"] = _encode_unvalidated(_openapi_value.id))
    _openapi_value.name isa Absent ||
        (_openapi_output["name"] = _encode_unvalidated(_openapi_value.name))
    _openapi_value.available isa Absent ||
        (_openapi_output["available"] = _encode_unvalidated(_openapi_value.available))
    _openapi_value.bus isa Absent ||
        (_openapi_output["bus"] = _encode_unvalidated(_openapi_value.bus))
    _openapi_value.remote_regulated_bus isa Absent || (
        _openapi_output["remote_regulated_bus"] =
            _encode_unvalidated(_openapi_value.remote_regulated_bus)
    )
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
    _openapi_value.reactive_power_limits isa Absent || (
        _openapi_output["reactive_power_limits"] =
            _encode_unvalidated(_openapi_value.reactive_power_limits)
    )
    _openapi_value.power_factor_setpoint isa Absent || (
        _openapi_output["power_factor_setpoint"] =
            _encode_unvalidated(_openapi_value.power_factor_setpoint)
    )
    _openapi_value.operation_cost isa Absent || (
        _openapi_output["operation_cost"] =
            _encode_unvalidated(_openapi_value.operation_cost)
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
_encode(_openapi_value::RenewableDispatch) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-2a596c7ad88e57b60d9e.json",
        pointer="",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding RenewableDispatch";
    direction=:neutral,
)

function _form_fields(_openapi_value::RenewableDispatch)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.id isa Absent || push!(_openapi_output, "id" => _openapi_value.id)
    _openapi_value.name isa Absent || push!(_openapi_output, "name" => _openapi_value.name)
    _openapi_value.available isa Absent ||
        push!(_openapi_output, "available" => _openapi_value.available)
    _openapi_value.bus isa Absent || push!(_openapi_output, "bus" => _openapi_value.bus)
    _openapi_value.remote_regulated_bus isa Absent || push!(
        _openapi_output,
        "remote_regulated_bus" => _openapi_value.remote_regulated_bus,
    )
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
    _openapi_value.reactive_power_limits isa Absent || push!(
        _openapi_output,
        "reactive_power_limits" => _openapi_value.reactive_power_limits,
    )
    _openapi_value.power_factor_setpoint isa Absent || push!(
        _openapi_output,
        "power_factor_setpoint" => _openapi_value.power_factor_setpoint,
    )
    _openapi_value.operation_cost isa Absent ||
        push!(_openapi_output, "operation_cost" => _openapi_value.operation_cost)
    _openapi_value.base_power isa Absent ||
        push!(_openapi_output, "base_power" => _openapi_value.base_power)
    _openapi_value.power_units isa Absent ||
        push!(_openapi_output, "power_units" => _openapi_value.power_units)
    _openapi_value.dynamic_injector isa Absent ||
        push!(_openapi_output, "dynamic_injector" => _openapi_value.dynamic_injector)
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
