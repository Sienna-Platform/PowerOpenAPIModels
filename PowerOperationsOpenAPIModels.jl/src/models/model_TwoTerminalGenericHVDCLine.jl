"""
    TwoTerminalGenericHVDCLine

A High Voltage DC line, which must be connected to an ACBus on each end. This model is appropriate for operational simulations with a linearized DC power flow approximation with losses proportional to the power flow. For modeling a DC network, see TModelHVDCLine.

  - `id`: Unique integer identifier for this component.
  - `name`: Name of the component. Components of the same type (e.g., `PowerLoad`) must have unique names, but components of different types (e.g., `PowerLoad` and `ACBus`) can have the same name.
  - `available`: Indicator of whether the component is connected and online (`true`) or disconnected, offline, or down (`false`).
  - `active_power_setpoint`: Scheduled active power transfer from the `from` bus to the `to` bus. The solved from and to flows and the loss are outputs. Units: per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu .
  - `arc`: An Arc defining this line `from` a bus `to` another bus.
  - `rating`: Transfer rating of the DC line, independent of the converter ratings at each end. Units: per power_units — NATURAL_UNITS: MVA, COMPONENT_BASE: pu .
  - `rating_from`: Converter rating in the `from` bus. Absent means the converter imposes no limit beyond `rating`. Units: per power_units — NATURAL_UNITS: MVA, COMPONENT_BASE: pu .
  - `rating_to`: Converter rating in the `to` bus. Absent means the converter imposes no limit beyond `rating`. Units: per power_units — NATURAL_UNITS: MVA, COMPONENT_BASE: pu .
  - `operational_flow_limit`: Operator-set minimum and maximum flow in each direction, applied in addition to `rating`. Absent means no operational limit. Units: per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu .
  - `reactive_power_limits_from`: Minimum and maximum reactive power limits to the FROM node. Units: per power_units — NATURAL_UNITS: MVAr, COMPONENT_BASE: pu .
  - `reactive_power_limits_to`: Minimum and maximum reactive power limits to the TO node. Units: per power_units — NATURAL_UNITS: MVAr, COMPONENT_BASE: pu .
  - `loss`: Loss model coefficients. It accepts a linear model with a constant loss and a proportional loss rate (MW of loss per MW of flow). It also accepts a Piecewise loss, with N segments to specify different proportional losses for different segments.
  - `base_power`: System base power for per-unitization of this component's per-unit fields, recorded per component in lieu of a system-level table. Units: MVA.
  - `power_units`: Unit basis for this component's power-family fields (active/reactive/apparent power, ratings, limits, ramp rates). COMPONENT_BASE: per unit on this component's own base_power. NATURAL_UNITS: the field's physical unit.
"""
Base.@kwdef struct TwoTerminalGenericHVDCLine <: APIModel
    id::Int64
    name::String
    available::Bool
    active_power_setpoint::Float64
    arc::Int64
    rating::Float64
    rating_from::Union{Absent, Float64, Nothing} = ABSENT
    rating_to::Union{Absent, Float64, Nothing} = ABSENT
    operational_flow_limit::Union{Absent, Nothing, OperationalFlowLimit} = ABSENT
    reactive_power_limits_from::MinMax
    reactive_power_limits_to::MinMax
    loss::Union{Absent, LossCurve, Nothing} = ABSENT
    base_power::Float64
    power_units::UnitSystem
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{TwoTerminalGenericHVDCLine}, value) =
    _decode(TwoTerminalGenericHVDCLine, value, true)
function _decode(::Type{TwoTerminalGenericHVDCLine}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-c2711d986ad91df118ba.json",
            pointer="",
        ),
        _openapi_raw,
        "decoding TwoTerminalGenericHVDCLine";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "TwoTerminalGenericHVDCLine")
    _openapi_field_id = _decode_zoned(
        Int64,
        _required(_openapi_object, "id", "TwoTerminalGenericHVDCLine"),
        false,
    )
    _openapi_field_name = _decode_zoned(
        String,
        _required(_openapi_object, "name", "TwoTerminalGenericHVDCLine"),
        false,
    )
    _openapi_field_available = _decode_zoned(
        Bool,
        _required(_openapi_object, "available", "TwoTerminalGenericHVDCLine"),
        false,
    )
    _openapi_field_active_power_setpoint = _decode_zoned(
        Float64,
        _required(_openapi_object, "active_power_setpoint", "TwoTerminalGenericHVDCLine"),
        false,
    )
    _openapi_field_arc = _decode_zoned(
        Int64,
        _required(_openapi_object, "arc", "TwoTerminalGenericHVDCLine"),
        false,
    )
    _openapi_field_rating = _decode_zoned(
        Float64,
        _required(_openapi_object, "rating", "TwoTerminalGenericHVDCLine"),
        false,
    )
    _openapi_field_rating_from =
        haskey(_openapi_object, "rating_from") ?
        _decode_zoned(
            Union{Absent, Float64, Nothing},
            _openapi_object["rating_from"],
            false,
        ) : ABSENT
    _openapi_field_rating_to =
        haskey(_openapi_object, "rating_to") ?
        _decode_zoned(
            Union{Absent, Float64, Nothing},
            _openapi_object["rating_to"],
            false,
        ) : ABSENT
    _openapi_field_operational_flow_limit =
        haskey(_openapi_object, "operational_flow_limit") ?
        _decode_zoned(
            Union{Absent, Nothing, OperationalFlowLimit},
            _openapi_object["operational_flow_limit"],
            false,
        ) : ABSENT
    _openapi_field_reactive_power_limits_from = _decode_zoned(
        MinMax,
        _required(
            _openapi_object,
            "reactive_power_limits_from",
            "TwoTerminalGenericHVDCLine",
        ),
        false,
    )
    _openapi_field_reactive_power_limits_to = _decode_zoned(
        MinMax,
        _required(
            _openapi_object,
            "reactive_power_limits_to",
            "TwoTerminalGenericHVDCLine",
        ),
        false,
    )
    _openapi_field_loss =
        haskey(_openapi_object, "loss") ?
        _decode_zoned(Union{Absent, LossCurve, Nothing}, _openapi_object["loss"], false) :
        ABSENT
    _openapi_field_base_power = _decode_zoned(
        Float64,
        _required(_openapi_object, "base_power", "TwoTerminalGenericHVDCLine"),
        false,
    )
    _openapi_field_power_units = _decode_zoned(
        UnitSystem,
        _required(_openapi_object, "power_units", "TwoTerminalGenericHVDCLine"),
        false,
    )
    _openapi_additional_properties = Dict{String, Any}()
    for (_openapi_key, _openapi_item) in _openapi_object
        String(_openapi_key) in (
            "id",
            "name",
            "available",
            "active_power_setpoint",
            "arc",
            "rating",
            "rating_from",
            "rating_to",
            "operational_flow_limit",
            "reactive_power_limits_from",
            "reactive_power_limits_to",
            "loss",
            "base_power",
            "power_units",
        ) && continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return TwoTerminalGenericHVDCLine(;
        id=_openapi_field_id,
        name=_openapi_field_name,
        available=_openapi_field_available,
        active_power_setpoint=_openapi_field_active_power_setpoint,
        arc=_openapi_field_arc,
        rating=_openapi_field_rating,
        rating_from=_openapi_field_rating_from,
        rating_to=_openapi_field_rating_to,
        operational_flow_limit=_openapi_field_operational_flow_limit,
        reactive_power_limits_from=_openapi_field_reactive_power_limits_from,
        reactive_power_limits_to=_openapi_field_reactive_power_limits_to,
        loss=_openapi_field_loss,
        base_power=_openapi_field_base_power,
        power_units=_openapi_field_power_units,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::TwoTerminalGenericHVDCLine)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.id isa Absent ||
        (_openapi_output["id"] = _encode_unvalidated(_openapi_value.id))
    _openapi_value.name isa Absent ||
        (_openapi_output["name"] = _encode_unvalidated(_openapi_value.name))
    _openapi_value.available isa Absent ||
        (_openapi_output["available"] = _encode_unvalidated(_openapi_value.available))
    _openapi_value.active_power_setpoint isa Absent || (
        _openapi_output["active_power_setpoint"] =
            _encode_unvalidated(_openapi_value.active_power_setpoint)
    )
    _openapi_value.arc isa Absent ||
        (_openapi_output["arc"] = _encode_unvalidated(_openapi_value.arc))
    _openapi_value.rating isa Absent ||
        (_openapi_output["rating"] = _encode_unvalidated(_openapi_value.rating))
    _openapi_value.rating_from isa Absent ||
        (_openapi_output["rating_from"] = _encode_unvalidated(_openapi_value.rating_from))
    _openapi_value.rating_to isa Absent ||
        (_openapi_output["rating_to"] = _encode_unvalidated(_openapi_value.rating_to))
    _openapi_value.operational_flow_limit isa Absent || (
        _openapi_output["operational_flow_limit"] =
            _encode_unvalidated(_openapi_value.operational_flow_limit)
    )
    _openapi_value.reactive_power_limits_from isa Absent || (
        _openapi_output["reactive_power_limits_from"] =
            _encode_unvalidated(_openapi_value.reactive_power_limits_from)
    )
    _openapi_value.reactive_power_limits_to isa Absent || (
        _openapi_output["reactive_power_limits_to"] =
            _encode_unvalidated(_openapi_value.reactive_power_limits_to)
    )
    _openapi_value.loss isa Absent ||
        (_openapi_output["loss"] = _encode_unvalidated(_openapi_value.loss))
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
_encode(_openapi_value::TwoTerminalGenericHVDCLine) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-c2711d986ad91df118ba.json",
        pointer="",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding TwoTerminalGenericHVDCLine";
    direction=:neutral,
)

function _form_fields(_openapi_value::TwoTerminalGenericHVDCLine)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.id isa Absent || push!(_openapi_output, "id" => _openapi_value.id)
    _openapi_value.name isa Absent || push!(_openapi_output, "name" => _openapi_value.name)
    _openapi_value.available isa Absent ||
        push!(_openapi_output, "available" => _openapi_value.available)
    _openapi_value.active_power_setpoint isa Absent || push!(
        _openapi_output,
        "active_power_setpoint" => _openapi_value.active_power_setpoint,
    )
    _openapi_value.arc isa Absent || push!(_openapi_output, "arc" => _openapi_value.arc)
    _openapi_value.rating isa Absent ||
        push!(_openapi_output, "rating" => _openapi_value.rating)
    _openapi_value.rating_from isa Absent ||
        push!(_openapi_output, "rating_from" => _openapi_value.rating_from)
    _openapi_value.rating_to isa Absent ||
        push!(_openapi_output, "rating_to" => _openapi_value.rating_to)
    _openapi_value.operational_flow_limit isa Absent || push!(
        _openapi_output,
        "operational_flow_limit" => _openapi_value.operational_flow_limit,
    )
    _openapi_value.reactive_power_limits_from isa Absent || push!(
        _openapi_output,
        "reactive_power_limits_from" => _openapi_value.reactive_power_limits_from,
    )
    _openapi_value.reactive_power_limits_to isa Absent || push!(
        _openapi_output,
        "reactive_power_limits_to" => _openapi_value.reactive_power_limits_to,
    )
    _openapi_value.loss isa Absent || push!(_openapi_output, "loss" => _openapi_value.loss)
    _openapi_value.base_power isa Absent ||
        push!(_openapi_output, "base_power" => _openapi_value.base_power)
    _openapi_value.power_units isa Absent ||
        push!(_openapi_output, "power_units" => _openapi_value.power_units)
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
