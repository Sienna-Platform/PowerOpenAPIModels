"""
    LogicalGenerationUnitOperationCost

Operating cost of generation.
"""
struct LogicalGenerationUnitOperationCost <: OneOfAPIModel
    value::Union{
        ImportExportTimeSeriesCost,
        MarketBidCost,
        MarketBidTimeSeriesCost,
        ThermalGenerationCost,
    }
end
_decode(::Type{LogicalGenerationUnitOperationCost}, value) =
    _decode(LogicalGenerationUnitOperationCost, value, true)
function _decode(::Type{LogicalGenerationUnitOperationCost}, value, _openapi_validate::Bool)
    object = _object(value, "LogicalGenerationUnitOperationCost")
    tag = get(object, "cost_type", ABSENT)
    tag isa Absent ||
        tag isa AbstractString ||
        throw(
            DecodeError(
                "discriminator value must be a string for LogicalGenerationUnitOperationCost",
            ),
        )
    selected = get(
        Dict(
            "IMPORT_EXPORT_TIME_SERIES" => (
                ImportExportTimeSeriesCost,
                (
                    resource="https://openapi.invalid/schema/external-6c7b899e6ece5010f78a.json",
                    pointer="/\$defs/ImportExportTimeSeriesCost",
                ),
            ),
            "MARKET_BID" => (
                MarketBidCost,
                (
                    resource="https://openapi.invalid/schema/external-6c7b899e6ece5010f78a.json",
                    pointer="/\$defs/MarketBidCost",
                ),
            ),
            "MARKET_BID_TIME_SERIES" => (
                MarketBidTimeSeriesCost,
                (
                    resource="https://openapi.invalid/schema/external-6c7b899e6ece5010f78a.json",
                    pointer="/\$defs/MarketBidTimeSeriesCost",
                ),
            ),
            "THERMAL" => (
                ThermalGenerationCost,
                (
                    resource="https://openapi.invalid/schema/external-6c7b899e6ece5010f78a.json",
                    pointer="/\$defs/ThermalGenerationCost",
                ),
            ),
        ),
        tag isa Absent ? "" : String(tag),
        nothing,
    )
    selected === nothing && throw(
        DecodeError(
            "unknown discriminator value $(repr(tag)) for LogicalGenerationUnitOperationCost",
        ),
    )
    _openapi_validate && _validate_schema(
        _SPEC,
        selected[2],
        value,
        "decoding LogicalGenerationUnitOperationCost";
        direction=:neutral,
    )
    return LogicalGenerationUnitOperationCost(_decode(selected[1], value, false))
end
function _encode_unvalidated(value::LogicalGenerationUnitOperationCost)
    output = _encode_unvalidated(value.value)
    return output
end
_encode(value::LogicalGenerationUnitOperationCost) = _encode(value.value)
