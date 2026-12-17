"""
    HydroGenerationCost

Cost representation for hydro gen units

  - `variable_operation_cost`: Variable production cost of a device, selected by `variable_cost_type` between a curve denominated directly in currency (`COST`) and one denominated in energy input (fuel or heat) with a separate price (`ENERGY_INPUT`).
"""
Base.@kwdef struct HydroGenerationCost <: APIModel
    cost_type::String = "HYDRO_GEN"
    fixed::Union{Absent, Float64, Nothing} = ABSENT
    variable_operation_cost::ProductionVariableCostCurve
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{HydroGenerationCost}, value) = _decode(HydroGenerationCost, value, true)
function _decode(::Type{HydroGenerationCost}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-51c57f44618e4da906cb.json",
            pointer="/\$defs/HydroGenerationCost",
        ),
        _openapi_raw,
        "decoding HydroGenerationCost";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "HydroGenerationCost")
    _openapi_field_cost_type =
        haskey(_openapi_object, "cost_type") ?
        _decode_zoned(String, _openapi_object["cost_type"], false) : "HYDRO_GEN"
    _openapi_field_fixed =
        haskey(_openapi_object, "fixed") ?
        _decode_zoned(Union{Absent, Float64, Nothing}, _openapi_object["fixed"], false) :
        ABSENT
    _openapi_field_variable_operation_cost = _decode_zoned(
        ProductionVariableCostCurve,
        _required(_openapi_object, "variable_operation_cost", "HydroGenerationCost"),
        false,
    )
    _openapi_additional_properties = Dict{String, Any}()
    for (_openapi_key, _openapi_item) in _openapi_object
        String(_openapi_key) in ("cost_type", "fixed", "variable_operation_cost") &&
            continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return HydroGenerationCost(;
        cost_type=_openapi_field_cost_type,
        fixed=_openapi_field_fixed,
        variable_operation_cost=_openapi_field_variable_operation_cost,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::HydroGenerationCost)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.cost_type isa Absent ||
        (_openapi_output["cost_type"] = _encode_unvalidated(_openapi_value.cost_type))
    _openapi_value.fixed isa Absent ||
        (_openapi_output["fixed"] = _encode_unvalidated(_openapi_value.fixed))
    _openapi_value.variable_operation_cost isa Absent || (
        _openapi_output["variable_operation_cost"] =
            _encode_unvalidated(_openapi_value.variable_operation_cost)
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
_encode(_openapi_value::HydroGenerationCost) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-51c57f44618e4da906cb.json",
        pointer="/\$defs/HydroGenerationCost",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding HydroGenerationCost";
    direction=:neutral,
)

function _form_fields(_openapi_value::HydroGenerationCost)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.cost_type isa Absent ||
        push!(_openapi_output, "cost_type" => _openapi_value.cost_type)
    _openapi_value.fixed isa Absent ||
        push!(_openapi_output, "fixed" => _openapi_value.fixed)
    _openapi_value.variable_operation_cost isa Absent || push!(
        _openapi_output,
        "variable_operation_cost" => _openapi_value.variable_operation_cost,
    )
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
