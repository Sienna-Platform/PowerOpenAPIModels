"""
    ThermalMultiStart

A thermal generator, such as a fossil fuel or nuclear generator, that can start-up again from a *hot*, *warm*, or *cold* state.

`ThermalMultiStart` has a detailed representation of the start-up process based on the time elapsed since the last shut down, as well as a detailed shut-down process. The model is based on "Tight and Compact MILP Formulation for the Thermal Unit Commitment Problem.". For a simplified representation of the start-up and shut-down processes, see `ThermalStandard`.

  - `id`: Unique integer identifier for this component.
  - `name`: Name of the component. Components of the same type (e.g., `PowerLoad`) must have unique names, but components of different types (e.g., `PowerLoad` and `ACBus`) can have the same name.
  - `available`: Indicator of whether the component is connected and online (`true`) or disconnected, offline, or down (`false`).
  - `status`: Operating state of the unit at the start of a simulation.
  - `commitment_mode`: Commitment mode of the unit.
  - `bus`: ID of the bus that this component is connected to.
  - `remote_regulated_bus`: ID of the bus whose voltage this device regulates, to the `voltage_setpoint` of that bus, while the device regulates voltage; null regulates the bus this device is connected to. A value equal to `bus` is invalid.
  - `active_power_setpoint`: Active power dispatch setpoint. `null` when the source gives no setpoint. Units: per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu .
  - `reactive_power_setpoint`: Reactive power setpoint of the device. `null` when the source gives no setpoint. Units: per power_units — NATURAL_UNITS: MVAr, COMPONENT_BASE: pu .
  - `rating`: Maximum AC side output power rating of the unit. Not to be confused with base_power. Units: per power_units — NATURAL_UNITS: MVA, COMPONENT_BASE: pu .
  - `prime_mover_type`: Prime mover technology according to EIA 923.
  - `fuel`: Prime mover fuel according to EIA 923.
  - `active_power_limits`: Minimum and maximum stable active power levels. Units: per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu .
  - `reactive_power_limits`: Minimum and maximum reactive power limits. Set to `null` if not applicable. Units: per power_units — NATURAL_UNITS: MVAr, COMPONENT_BASE: pu .
  - `ramp_limits`: Ramp up and ramp down limits. Units: per power_units — NATURAL_UNITS: MW/min, COMPONENT_BASE: pu/min .
  - `power_trajectory`: Power trajectory the unit will take during the start-up and shut-down ramp process. Units: per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu .
  - `time_limits`: Minimum up and minimum down time limits. Units: min.
  - `start_time_limits`: Time limits for start-up based on turbine temperature. Units: min.
  - `start_types`: Number of start-up based on turbine temperature, where `1` = *hot*, `2` = *warm*, and `3` = *cold*.
  - `operation_cost`: Operating cost of generation. or MarketBidCost
  - `base_power`: Base power of the unit for per unitization. Units: MVA.
  - `power_units`: Unit basis for this component's power-family fields (active/reactive/apparent power, ratings, limits, ramp rates). COMPONENT_BASE: per unit on this component's own base_power. NATURAL_UNITS: the field's physical unit.
  - `time_at_status`: Time the generator has been in its current status. Units: min.
  - `dynamic_injector`: ID of the corresponding dynamic injection device, if any.
  - `switching_times`: Time it takes the unit to switch ONLINE (`up`) or OFFLINE (`down`) after a start or shut-down is initiated. Set to `null` if not modeled. Units: min.
"""
Base.@kwdef struct ThermalMultiStart <: APIModel
    id::Int64
    name::String
    available::Bool
    status::OperationalStates
    commitment_mode::Union{Absent, CommitmentModes, Nothing} = ABSENT
    bus::Int64
    remote_regulated_bus::Union{Absent, Union{Int64, Nothing}} = ABSENT
    active_power_setpoint::Union{Float64, Nothing}
    reactive_power_setpoint::Union{Float64, Nothing}
    rating::Float64
    prime_mover_type::PrimeMovers
    fuel::ThermalFuels
    active_power_limits::MinMax
    reactive_power_limits::Union{Absent, Nothing, MinMax} = ABSENT
    ramp_limits::Union{Absent, Nothing, UpDown} = ABSENT
    power_trajectory::Union{Absent, Nothing, StartUpShutDown} = ABSENT
    time_limits::Union{Absent, Nothing, UpDown} = ABSENT
    start_time_limits::Union{Absent, Nothing, StartUpStages} = ABSENT
    start_types::Int64
    operation_cost::ThermalMultiStartOperationCost
    base_power::Float64
    power_units::UnitSystem
    time_at_status::Union{Absent, Float64, Nothing} = ABSENT
    dynamic_injector::Union{Absent, Union{Int64, Nothing}} = ABSENT
    switching_times::Union{Absent, Nothing, UpDown} = ABSENT
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{ThermalMultiStart}, value) = _decode(ThermalMultiStart, value, true)
function _decode(::Type{ThermalMultiStart}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-372916d5882ac5f0a0ab.json",
            pointer="",
        ),
        _openapi_raw,
        "decoding ThermalMultiStart";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "ThermalMultiStart")
    _openapi_field_id =
        _decode_zoned(Int64, _required(_openapi_object, "id", "ThermalMultiStart"), false)
    _openapi_field_name = _decode_zoned(
        String,
        _required(_openapi_object, "name", "ThermalMultiStart"),
        false,
    )
    _openapi_field_available = _decode_zoned(
        Bool,
        _required(_openapi_object, "available", "ThermalMultiStart"),
        false,
    )
    _openapi_field_status = _decode_zoned(
        OperationalStates,
        _required(_openapi_object, "status", "ThermalMultiStart"),
        false,
    )
    _openapi_field_commitment_mode =
        haskey(_openapi_object, "commitment_mode") ?
        _decode_zoned(
            Union{Absent, CommitmentModes, Nothing},
            _openapi_object["commitment_mode"],
            false,
        ) : ABSENT
    _openapi_field_bus =
        _decode_zoned(Int64, _required(_openapi_object, "bus", "ThermalMultiStart"), false)
    _openapi_field_remote_regulated_bus =
        haskey(_openapi_object, "remote_regulated_bus") ?
        _decode_zoned(
            Union{Absent, Union{Int64, Nothing}},
            _openapi_object["remote_regulated_bus"],
            false,
        ) : ABSENT
    _openapi_field_active_power_setpoint = _decode_zoned(
        Union{Float64, Nothing},
        _required(_openapi_object, "active_power_setpoint", "ThermalMultiStart"),
        false,
    )
    _openapi_field_reactive_power_setpoint = _decode_zoned(
        Union{Float64, Nothing},
        _required(_openapi_object, "reactive_power_setpoint", "ThermalMultiStart"),
        false,
    )
    _openapi_field_rating = _decode_zoned(
        Float64,
        _required(_openapi_object, "rating", "ThermalMultiStart"),
        false,
    )
    _openapi_field_prime_mover_type = _decode_zoned(
        PrimeMovers,
        _required(_openapi_object, "prime_mover_type", "ThermalMultiStart"),
        false,
    )
    _openapi_field_fuel = _decode_zoned(
        ThermalFuels,
        _required(_openapi_object, "fuel", "ThermalMultiStart"),
        false,
    )
    _openapi_field_active_power_limits = _decode_zoned(
        MinMax,
        _required(_openapi_object, "active_power_limits", "ThermalMultiStart"),
        false,
    )
    _openapi_field_reactive_power_limits =
        haskey(_openapi_object, "reactive_power_limits") ?
        _decode_zoned(
            Union{Absent, Nothing, MinMax},
            _openapi_object["reactive_power_limits"],
            false,
        ) : ABSENT
    _openapi_field_ramp_limits =
        haskey(_openapi_object, "ramp_limits") ?
        _decode_zoned(
            Union{Absent, Nothing, UpDown},
            _openapi_object["ramp_limits"],
            false,
        ) : ABSENT
    _openapi_field_power_trajectory =
        haskey(_openapi_object, "power_trajectory") ?
        _decode_zoned(
            Union{Absent, Nothing, StartUpShutDown},
            _openapi_object["power_trajectory"],
            false,
        ) : ABSENT
    _openapi_field_time_limits =
        haskey(_openapi_object, "time_limits") ?
        _decode_zoned(
            Union{Absent, Nothing, UpDown},
            _openapi_object["time_limits"],
            false,
        ) : ABSENT
    _openapi_field_start_time_limits =
        haskey(_openapi_object, "start_time_limits") ?
        _decode_zoned(
            Union{Absent, Nothing, StartUpStages},
            _openapi_object["start_time_limits"],
            false,
        ) : ABSENT
    _openapi_field_start_types = _decode_zoned(
        Int64,
        _required(_openapi_object, "start_types", "ThermalMultiStart"),
        false,
    )
    _openapi_field_operation_cost = _decode_zoned(
        ThermalMultiStartOperationCost,
        _required(_openapi_object, "operation_cost", "ThermalMultiStart"),
        false,
    )
    _openapi_field_base_power = _decode_zoned(
        Float64,
        _required(_openapi_object, "base_power", "ThermalMultiStart"),
        false,
    )
    _openapi_field_power_units = _decode_zoned(
        UnitSystem,
        _required(_openapi_object, "power_units", "ThermalMultiStart"),
        false,
    )
    _openapi_field_time_at_status =
        haskey(_openapi_object, "time_at_status") ?
        _decode_zoned(
            Union{Absent, Float64, Nothing},
            _openapi_object["time_at_status"],
            false,
        ) : ABSENT
    _openapi_field_dynamic_injector =
        haskey(_openapi_object, "dynamic_injector") ?
        _decode_zoned(
            Union{Absent, Union{Int64, Nothing}},
            _openapi_object["dynamic_injector"],
            false,
        ) : ABSENT
    _openapi_field_switching_times =
        haskey(_openapi_object, "switching_times") ?
        _decode_zoned(
            Union{Absent, Nothing, UpDown},
            _openapi_object["switching_times"],
            false,
        ) : ABSENT
    _openapi_additional_properties = Dict{String, Any}()
    for (_openapi_key, _openapi_item) in _openapi_object
        String(_openapi_key) in (
            "id",
            "name",
            "available",
            "status",
            "commitment_mode",
            "bus",
            "remote_regulated_bus",
            "active_power_setpoint",
            "reactive_power_setpoint",
            "rating",
            "prime_mover_type",
            "fuel",
            "active_power_limits",
            "reactive_power_limits",
            "ramp_limits",
            "power_trajectory",
            "time_limits",
            "start_time_limits",
            "start_types",
            "operation_cost",
            "base_power",
            "power_units",
            "time_at_status",
            "dynamic_injector",
            "switching_times",
        ) && continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return ThermalMultiStart(;
        id=_openapi_field_id,
        name=_openapi_field_name,
        available=_openapi_field_available,
        status=_openapi_field_status,
        commitment_mode=_openapi_field_commitment_mode,
        bus=_openapi_field_bus,
        remote_regulated_bus=_openapi_field_remote_regulated_bus,
        active_power_setpoint=_openapi_field_active_power_setpoint,
        reactive_power_setpoint=_openapi_field_reactive_power_setpoint,
        rating=_openapi_field_rating,
        prime_mover_type=_openapi_field_prime_mover_type,
        fuel=_openapi_field_fuel,
        active_power_limits=_openapi_field_active_power_limits,
        reactive_power_limits=_openapi_field_reactive_power_limits,
        ramp_limits=_openapi_field_ramp_limits,
        power_trajectory=_openapi_field_power_trajectory,
        time_limits=_openapi_field_time_limits,
        start_time_limits=_openapi_field_start_time_limits,
        start_types=_openapi_field_start_types,
        operation_cost=_openapi_field_operation_cost,
        base_power=_openapi_field_base_power,
        power_units=_openapi_field_power_units,
        time_at_status=_openapi_field_time_at_status,
        dynamic_injector=_openapi_field_dynamic_injector,
        switching_times=_openapi_field_switching_times,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::ThermalMultiStart)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.id isa Absent ||
        (_openapi_output["id"] = _encode_unvalidated(_openapi_value.id))
    _openapi_value.name isa Absent ||
        (_openapi_output["name"] = _encode_unvalidated(_openapi_value.name))
    _openapi_value.available isa Absent ||
        (_openapi_output["available"] = _encode_unvalidated(_openapi_value.available))
    _openapi_value.status isa Absent ||
        (_openapi_output["status"] = _encode_unvalidated(_openapi_value.status))
    _openapi_value.commitment_mode isa Absent || (
        _openapi_output["commitment_mode"] =
            _encode_unvalidated(_openapi_value.commitment_mode)
    )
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
    _openapi_value.fuel isa Absent ||
        (_openapi_output["fuel"] = _encode_unvalidated(_openapi_value.fuel))
    _openapi_value.active_power_limits isa Absent || (
        _openapi_output["active_power_limits"] =
            _encode_unvalidated(_openapi_value.active_power_limits)
    )
    _openapi_value.reactive_power_limits isa Absent || (
        _openapi_output["reactive_power_limits"] =
            _encode_unvalidated(_openapi_value.reactive_power_limits)
    )
    _openapi_value.ramp_limits isa Absent ||
        (_openapi_output["ramp_limits"] = _encode_unvalidated(_openapi_value.ramp_limits))
    _openapi_value.power_trajectory isa Absent || (
        _openapi_output["power_trajectory"] =
            _encode_unvalidated(_openapi_value.power_trajectory)
    )
    _openapi_value.time_limits isa Absent ||
        (_openapi_output["time_limits"] = _encode_unvalidated(_openapi_value.time_limits))
    _openapi_value.start_time_limits isa Absent || (
        _openapi_output["start_time_limits"] =
            _encode_unvalidated(_openapi_value.start_time_limits)
    )
    _openapi_value.start_types isa Absent ||
        (_openapi_output["start_types"] = _encode_unvalidated(_openapi_value.start_types))
    _openapi_value.operation_cost isa Absent || (
        _openapi_output["operation_cost"] =
            _encode_unvalidated(_openapi_value.operation_cost)
    )
    _openapi_value.base_power isa Absent ||
        (_openapi_output["base_power"] = _encode_unvalidated(_openapi_value.base_power))
    _openapi_value.power_units isa Absent ||
        (_openapi_output["power_units"] = _encode_unvalidated(_openapi_value.power_units))
    _openapi_value.time_at_status isa Absent || (
        _openapi_output["time_at_status"] =
            _encode_unvalidated(_openapi_value.time_at_status)
    )
    _openapi_value.dynamic_injector isa Absent || (
        _openapi_output["dynamic_injector"] =
            _encode_unvalidated(_openapi_value.dynamic_injector)
    )
    _openapi_value.switching_times isa Absent || (
        _openapi_output["switching_times"] =
            _encode_unvalidated(_openapi_value.switching_times)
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
_encode(_openapi_value::ThermalMultiStart) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-372916d5882ac5f0a0ab.json",
        pointer="",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding ThermalMultiStart";
    direction=:neutral,
)

function _form_fields(_openapi_value::ThermalMultiStart)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.id isa Absent || push!(_openapi_output, "id" => _openapi_value.id)
    _openapi_value.name isa Absent || push!(_openapi_output, "name" => _openapi_value.name)
    _openapi_value.available isa Absent ||
        push!(_openapi_output, "available" => _openapi_value.available)
    _openapi_value.status isa Absent ||
        push!(_openapi_output, "status" => _openapi_value.status)
    _openapi_value.commitment_mode isa Absent ||
        push!(_openapi_output, "commitment_mode" => _openapi_value.commitment_mode)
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
    _openapi_value.fuel isa Absent || push!(_openapi_output, "fuel" => _openapi_value.fuel)
    _openapi_value.active_power_limits isa Absent ||
        push!(_openapi_output, "active_power_limits" => _openapi_value.active_power_limits)
    _openapi_value.reactive_power_limits isa Absent || push!(
        _openapi_output,
        "reactive_power_limits" => _openapi_value.reactive_power_limits,
    )
    _openapi_value.ramp_limits isa Absent ||
        push!(_openapi_output, "ramp_limits" => _openapi_value.ramp_limits)
    _openapi_value.power_trajectory isa Absent ||
        push!(_openapi_output, "power_trajectory" => _openapi_value.power_trajectory)
    _openapi_value.time_limits isa Absent ||
        push!(_openapi_output, "time_limits" => _openapi_value.time_limits)
    _openapi_value.start_time_limits isa Absent ||
        push!(_openapi_output, "start_time_limits" => _openapi_value.start_time_limits)
    _openapi_value.start_types isa Absent ||
        push!(_openapi_output, "start_types" => _openapi_value.start_types)
    _openapi_value.operation_cost isa Absent ||
        push!(_openapi_output, "operation_cost" => _openapi_value.operation_cost)
    _openapi_value.base_power isa Absent ||
        push!(_openapi_output, "base_power" => _openapi_value.base_power)
    _openapi_value.power_units isa Absent ||
        push!(_openapi_output, "power_units" => _openapi_value.power_units)
    _openapi_value.time_at_status isa Absent ||
        push!(_openapi_output, "time_at_status" => _openapi_value.time_at_status)
    _openapi_value.dynamic_injector isa Absent ||
        push!(_openapi_output, "dynamic_injector" => _openapi_value.dynamic_injector)
    _openapi_value.switching_times isa Absent ||
        push!(_openapi_output, "switching_times" => _openapi_value.switching_times)
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
