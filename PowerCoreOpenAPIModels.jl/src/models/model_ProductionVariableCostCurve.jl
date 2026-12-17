"""
    ProductionVariableCostCurve

Variable production cost of a device, selected by `variable_cost_type` between a curve denominated directly in currency (`COST`) and one denominated in energy input (fuel or heat) with a separate price (`ENERGY_INPUT`).
"""
struct ProductionVariableCostCurve <: OneOfAPIModel
    value::Union{CostCurve, EnergyInputCurve}
end
_decode(::Type{ProductionVariableCostCurve}, value) =
    _decode(ProductionVariableCostCurve, value, true)
function _decode(::Type{ProductionVariableCostCurve}, value, _openapi_validate::Bool)
    object = _object(value, "ProductionVariableCostCurve")
    tag = get(object, "variable_cost_type", ABSENT)
    tag isa Absent ||
        tag isa AbstractString ||
        throw(
            DecodeError(
                "discriminator value must be a string for ProductionVariableCostCurve",
            ),
        )
    selected = get(
        Dict(
            "COST" => (
                CostCurve,
                (
                    resource="https://openapi.invalid/schema/external-51c57f44618e4da906cb.json",
                    pointer="/\$defs/CostCurve",
                ),
            ),
            "ENERGY_INPUT" => (
                EnergyInputCurve,
                (
                    resource="https://openapi.invalid/schema/external-51c57f44618e4da906cb.json",
                    pointer="/\$defs/EnergyInputCurve",
                ),
            ),
        ),
        tag isa Absent ? "" : String(tag),
        nothing,
    )
    selected === nothing && throw(
        DecodeError(
            "unknown discriminator value $(repr(tag)) for ProductionVariableCostCurve",
        ),
    )
    _openapi_validate && _validate_schema(
        _SPEC,
        selected[2],
        value,
        "decoding ProductionVariableCostCurve";
        direction=:neutral,
    )
    return ProductionVariableCostCurve(_decode(selected[1], value, false))
end
function _encode_unvalidated(value::ProductionVariableCostCurve)
    output = _encode_unvalidated(value.value)
    return output
end
_encode(value::ProductionVariableCostCurve) = _encode(value.value)
