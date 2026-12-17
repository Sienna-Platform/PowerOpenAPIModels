"""
    HybridPowerPlant

Attribute to represent a hybrid power plant: thermal units, loads, storage, and renewable units behind one grid interconnection. The plant has exactly one point of common coupling (PCC), at `bus`. Each member unit is recorded as a PlantAssociation row with group_index = 1. The interconnection fields describe the plant's connection to the grid at `bus`.

  - `name`: Name of the hybrid power plant
  - `bus`: ID of the bus at the point of interconnection of the plant with the grid. The interconnection fields apply at this bus.
  - `operation_cost`: `MarketBidCost` of the plant when it bids as one resource at `bus`, for example a behind-the-meter plant in a market. Omit when each member unit bids on its own. A model that uses this cost decides how it relates to the member units' costs.
  - `interconnection_rating`: Maximum rating of the plant's interconnection with the transmission network at `bus`. Omit if not applicable. Units: MVA.
  - `input_active_power_limits`: Minimum and maximum stable active power that the plant takes from the grid at the interconnection. Omit if not applicable. Units: MW.
  - `output_active_power_limits`: Minimum and maximum stable active power that the plant gives to the grid at the interconnection. Omit if not applicable. Units: MW.
  - `reactive_power_limits`: Minimum and maximum reactive power at the interconnection. Omit if not applicable. Units: MVAr.
  - `interconnection_efficiency`: Efficiency [0, 1.0] at the grid interconnection to model losses of the active power that flows `in` to and `out` of the plant at `bus`. Omit if not applicable.
"""
Base.@kwdef struct HybridPowerPlant <: APIModel
    id::Int64
    name::String
    bus::Int64
    operation_cost::Union{Absent, MarketBidCost, Nothing} = ABSENT
    interconnection_rating::Union{Absent, Float64, Nothing} = ABSENT
    input_active_power_limits::Union{Absent, MinMax, Nothing} = ABSENT
    output_active_power_limits::Union{Absent, MinMax, Nothing} = ABSENT
    reactive_power_limits::Union{Absent, MinMax, Nothing} = ABSENT
    interconnection_efficiency::Union{Absent, InOut, Nothing} = ABSENT
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{HybridPowerPlant}, value) = _decode(HybridPowerPlant, value, true)
function _decode(::Type{HybridPowerPlant}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-ee3032e7155ed3317a75.json",
            pointer="",
        ),
        _openapi_raw,
        "decoding HybridPowerPlant";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "HybridPowerPlant")
    _openapi_field_id =
        _decode_zoned(Int64, _required(_openapi_object, "id", "HybridPowerPlant"), false)
    _openapi_field_name =
        _decode_zoned(String, _required(_openapi_object, "name", "HybridPowerPlant"), false)
    _openapi_field_bus =
        _decode_zoned(Int64, _required(_openapi_object, "bus", "HybridPowerPlant"), false)
    _openapi_field_operation_cost =
        haskey(_openapi_object, "operation_cost") ?
        _decode_zoned(
            Union{Absent, MarketBidCost, Nothing},
            _openapi_object["operation_cost"],
            false,
        ) : ABSENT
    _openapi_field_interconnection_rating =
        haskey(_openapi_object, "interconnection_rating") ?
        _decode_zoned(
            Union{Absent, Float64, Nothing},
            _openapi_object["interconnection_rating"],
            false,
        ) : ABSENT
    _openapi_field_input_active_power_limits =
        haskey(_openapi_object, "input_active_power_limits") ?
        _decode_zoned(
            Union{Absent, MinMax, Nothing},
            _openapi_object["input_active_power_limits"],
            false,
        ) : ABSENT
    _openapi_field_output_active_power_limits =
        haskey(_openapi_object, "output_active_power_limits") ?
        _decode_zoned(
            Union{Absent, MinMax, Nothing},
            _openapi_object["output_active_power_limits"],
            false,
        ) : ABSENT
    _openapi_field_reactive_power_limits =
        haskey(_openapi_object, "reactive_power_limits") ?
        _decode_zoned(
            Union{Absent, MinMax, Nothing},
            _openapi_object["reactive_power_limits"],
            false,
        ) : ABSENT
    _openapi_field_interconnection_efficiency =
        haskey(_openapi_object, "interconnection_efficiency") ?
        _decode_zoned(
            Union{Absent, InOut, Nothing},
            _openapi_object["interconnection_efficiency"],
            false,
        ) : ABSENT
    _openapi_additional_properties = Dict{String, Any}()
    for (_openapi_key, _openapi_item) in _openapi_object
        String(_openapi_key) in (
            "id",
            "name",
            "bus",
            "operation_cost",
            "interconnection_rating",
            "input_active_power_limits",
            "output_active_power_limits",
            "reactive_power_limits",
            "interconnection_efficiency",
        ) && continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return HybridPowerPlant(;
        id=_openapi_field_id,
        name=_openapi_field_name,
        bus=_openapi_field_bus,
        operation_cost=_openapi_field_operation_cost,
        interconnection_rating=_openapi_field_interconnection_rating,
        input_active_power_limits=_openapi_field_input_active_power_limits,
        output_active_power_limits=_openapi_field_output_active_power_limits,
        reactive_power_limits=_openapi_field_reactive_power_limits,
        interconnection_efficiency=_openapi_field_interconnection_efficiency,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::HybridPowerPlant)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.id isa Absent ||
        (_openapi_output["id"] = _encode_unvalidated(_openapi_value.id))
    _openapi_value.name isa Absent ||
        (_openapi_output["name"] = _encode_unvalidated(_openapi_value.name))
    _openapi_value.bus isa Absent ||
        (_openapi_output["bus"] = _encode_unvalidated(_openapi_value.bus))
    _openapi_value.operation_cost isa Absent || (
        _openapi_output["operation_cost"] =
            _encode_unvalidated(_openapi_value.operation_cost)
    )
    _openapi_value.interconnection_rating isa Absent || (
        _openapi_output["interconnection_rating"] =
            _encode_unvalidated(_openapi_value.interconnection_rating)
    )
    _openapi_value.input_active_power_limits isa Absent || (
        _openapi_output["input_active_power_limits"] =
            _encode_unvalidated(_openapi_value.input_active_power_limits)
    )
    _openapi_value.output_active_power_limits isa Absent || (
        _openapi_output["output_active_power_limits"] =
            _encode_unvalidated(_openapi_value.output_active_power_limits)
    )
    _openapi_value.reactive_power_limits isa Absent || (
        _openapi_output["reactive_power_limits"] =
            _encode_unvalidated(_openapi_value.reactive_power_limits)
    )
    _openapi_value.interconnection_efficiency isa Absent || (
        _openapi_output["interconnection_efficiency"] =
            _encode_unvalidated(_openapi_value.interconnection_efficiency)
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
_encode(_openapi_value::HybridPowerPlant) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-ee3032e7155ed3317a75.json",
        pointer="",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding HybridPowerPlant";
    direction=:neutral,
)

function _form_fields(_openapi_value::HybridPowerPlant)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.id isa Absent || push!(_openapi_output, "id" => _openapi_value.id)
    _openapi_value.name isa Absent || push!(_openapi_output, "name" => _openapi_value.name)
    _openapi_value.bus isa Absent || push!(_openapi_output, "bus" => _openapi_value.bus)
    _openapi_value.operation_cost isa Absent ||
        push!(_openapi_output, "operation_cost" => _openapi_value.operation_cost)
    _openapi_value.interconnection_rating isa Absent || push!(
        _openapi_output,
        "interconnection_rating" => _openapi_value.interconnection_rating,
    )
    _openapi_value.input_active_power_limits isa Absent || push!(
        _openapi_output,
        "input_active_power_limits" => _openapi_value.input_active_power_limits,
    )
    _openapi_value.output_active_power_limits isa Absent || push!(
        _openapi_output,
        "output_active_power_limits" => _openapi_value.output_active_power_limits,
    )
    _openapi_value.reactive_power_limits isa Absent || push!(
        _openapi_output,
        "reactive_power_limits" => _openapi_value.reactive_power_limits,
    )
    _openapi_value.interconnection_efficiency isa Absent || push!(
        _openapi_output,
        "interconnection_efficiency" => _openapi_value.interconnection_efficiency,
    )
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
