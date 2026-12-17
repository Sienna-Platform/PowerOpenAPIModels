"""
    DemandRequirement

Demand requirements for a region. New demand enters at a stated peak in its construction year and scales forward by a growth rate; `value_of_lost_load` and `unserved_demand_curve` price whatever portion goes unserved.

  - `id`: ID for individual component.
  - `name`: Name of the component.
  - `available`: Indicator of whether the component is connected and online (`true`) or disconnected, offline, or down (`false`).
  - `power_systems_type`: Name of the operations component type that corresponds to this technology.
  - `conformity`: Indicator of how the demand requirement should conform to the load profile of existing technologies in the system. Should only be used for new demand requirements.
  - `growth_rate`: The annual growth rate of the demand requirement, used to scale present-day loads into future projections. Should only be used for conforming loads. Units: 1.
  - `new_demand_mw`: The value of the peak demand to be used for new DemandRequirements. Units: MW.
  - `new_construction_year`: The year in which the new demand requirement will be installed. Should only be used for new demand requirements.
  - `region`: Location where the component applies. Can be a zone or node.
  - `value_of_lost_load`: Value of unserved load. Units: USD/MWh.
  - `unserved_demand_curve`: Piecewise curve to scale the cost of unserved load based on the value of lost load. Units: USD/MWh.
"""
Base.@kwdef struct DemandRequirement <: APIModel
    id::Int64
    name::String
    available::Union{Absent, Bool, Nothing} = ABSENT
    power_systems_type::String
    conformity::Union{Absent, Nothing, String} = ABSENT
    growth_rate::Union{Absent, Float64, Nothing} = ABSENT
    new_demand_mw::Union{Absent, Float64, Nothing} = ABSENT
    new_construction_year::Union{Absent, Int64, Nothing} = ABSENT
    region::Union{Absent, Nothing, Vector{Int64}} = ABSENT
    value_of_lost_load::Union{Absent, Float64, Nothing} = ABSENT
    unserved_demand_curve::Union{Absent, DemandRequirementUnservedDemandCurve, Nothing} =
        ABSENT
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{DemandRequirement}, value) = _decode(DemandRequirement, value, true)
function _decode(::Type{DemandRequirement}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-6195854905af537ab71d.json",
            pointer="",
        ),
        _openapi_raw,
        "decoding DemandRequirement";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "DemandRequirement")
    _openapi_field_id =
        _decode_zoned(Int64, _required(_openapi_object, "id", "DemandRequirement"), false)
    _openapi_field_name = _decode_zoned(
        String,
        _required(_openapi_object, "name", "DemandRequirement"),
        false,
    )
    _openapi_field_available =
        haskey(_openapi_object, "available") ?
        _decode_zoned(Union{Absent, Bool, Nothing}, _openapi_object["available"], false) :
        ABSENT
    _openapi_field_power_systems_type = _decode_zoned(
        String,
        _required(_openapi_object, "power_systems_type", "DemandRequirement"),
        false,
    )
    _openapi_field_conformity =
        haskey(_openapi_object, "conformity") ?
        _decode_zoned(
            Union{Absent, Nothing, String},
            _openapi_object["conformity"],
            false,
        ) : ABSENT
    _openapi_field_growth_rate =
        haskey(_openapi_object, "growth_rate") ?
        _decode_zoned(
            Union{Absent, Float64, Nothing},
            _openapi_object["growth_rate"],
            false,
        ) : ABSENT
    _openapi_field_new_demand_mw =
        haskey(_openapi_object, "new_demand_mw") ?
        _decode_zoned(
            Union{Absent, Float64, Nothing},
            _openapi_object["new_demand_mw"],
            false,
        ) : ABSENT
    _openapi_field_new_construction_year =
        haskey(_openapi_object, "new_construction_year") ?
        _decode_zoned(
            Union{Absent, Int64, Nothing},
            _openapi_object["new_construction_year"],
            false,
        ) : ABSENT
    _openapi_field_region =
        haskey(_openapi_object, "region") ?
        _decode_zoned(
            Union{Absent, Nothing, Vector{Int64}},
            _openapi_object["region"],
            false,
        ) : ABSENT
    _openapi_field_value_of_lost_load =
        haskey(_openapi_object, "value_of_lost_load") ?
        _decode_zoned(
            Union{Absent, Float64, Nothing},
            _openapi_object["value_of_lost_load"],
            false,
        ) : ABSENT
    _openapi_field_unserved_demand_curve =
        haskey(_openapi_object, "unserved_demand_curve") ?
        _decode_zoned(
            Union{Absent, DemandRequirementUnservedDemandCurve, Nothing},
            _openapi_object["unserved_demand_curve"],
            false,
        ) : ABSENT
    _openapi_additional_properties = Dict{String, Any}()
    for (_openapi_key, _openapi_item) in _openapi_object
        String(_openapi_key) in (
            "id",
            "name",
            "available",
            "power_systems_type",
            "conformity",
            "growth_rate",
            "new_demand_mw",
            "new_construction_year",
            "region",
            "value_of_lost_load",
            "unserved_demand_curve",
        ) && continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return DemandRequirement(;
        id=_openapi_field_id,
        name=_openapi_field_name,
        available=_openapi_field_available,
        power_systems_type=_openapi_field_power_systems_type,
        conformity=_openapi_field_conformity,
        growth_rate=_openapi_field_growth_rate,
        new_demand_mw=_openapi_field_new_demand_mw,
        new_construction_year=_openapi_field_new_construction_year,
        region=_openapi_field_region,
        value_of_lost_load=_openapi_field_value_of_lost_load,
        unserved_demand_curve=_openapi_field_unserved_demand_curve,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::DemandRequirement)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.id isa Absent ||
        (_openapi_output["id"] = _encode_unvalidated(_openapi_value.id))
    _openapi_value.name isa Absent ||
        (_openapi_output["name"] = _encode_unvalidated(_openapi_value.name))
    _openapi_value.available isa Absent ||
        (_openapi_output["available"] = _encode_unvalidated(_openapi_value.available))
    _openapi_value.power_systems_type isa Absent || (
        _openapi_output["power_systems_type"] =
            _encode_unvalidated(_openapi_value.power_systems_type)
    )
    _openapi_value.conformity isa Absent ||
        (_openapi_output["conformity"] = _encode_unvalidated(_openapi_value.conformity))
    _openapi_value.growth_rate isa Absent ||
        (_openapi_output["growth_rate"] = _encode_unvalidated(_openapi_value.growth_rate))
    _openapi_value.new_demand_mw isa Absent || (
        _openapi_output["new_demand_mw"] =
            _encode_unvalidated(_openapi_value.new_demand_mw)
    )
    _openapi_value.new_construction_year isa Absent || (
        _openapi_output["new_construction_year"] =
            _encode_unvalidated(_openapi_value.new_construction_year)
    )
    _openapi_value.region isa Absent ||
        (_openapi_output["region"] = _encode_unvalidated(_openapi_value.region))
    _openapi_value.value_of_lost_load isa Absent || (
        _openapi_output["value_of_lost_load"] =
            _encode_unvalidated(_openapi_value.value_of_lost_load)
    )
    _openapi_value.unserved_demand_curve isa Absent || (
        _openapi_output["unserved_demand_curve"] =
            _encode_unvalidated(_openapi_value.unserved_demand_curve)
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
_encode(_openapi_value::DemandRequirement) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-6195854905af537ab71d.json",
        pointer="",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding DemandRequirement";
    direction=:neutral,
)

function _form_fields(_openapi_value::DemandRequirement)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.id isa Absent || push!(_openapi_output, "id" => _openapi_value.id)
    _openapi_value.name isa Absent || push!(_openapi_output, "name" => _openapi_value.name)
    _openapi_value.available isa Absent ||
        push!(_openapi_output, "available" => _openapi_value.available)
    _openapi_value.power_systems_type isa Absent ||
        push!(_openapi_output, "power_systems_type" => _openapi_value.power_systems_type)
    _openapi_value.conformity isa Absent ||
        push!(_openapi_output, "conformity" => _openapi_value.conformity)
    _openapi_value.growth_rate isa Absent ||
        push!(_openapi_output, "growth_rate" => _openapi_value.growth_rate)
    _openapi_value.new_demand_mw isa Absent ||
        push!(_openapi_output, "new_demand_mw" => _openapi_value.new_demand_mw)
    _openapi_value.new_construction_year isa Absent || push!(
        _openapi_output,
        "new_construction_year" => _openapi_value.new_construction_year,
    )
    _openapi_value.region isa Absent ||
        push!(_openapi_output, "region" => _openapi_value.region)
    _openapi_value.value_of_lost_load isa Absent ||
        push!(_openapi_output, "value_of_lost_load" => _openapi_value.value_of_lost_load)
    _openapi_value.unserved_demand_curve isa Absent || push!(
        _openapi_output,
        "unserved_demand_curve" => _openapi_value.unserved_demand_curve,
    )
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
