"""
    EnergyInputCurve

Variable operation cost of a device in the energy it takes in, with the price of that energy. Units: x-axis per power_units — NATURAL_UNITS: MW, COMPONENT_BASE: pu ; y-axis energy_input_units per hour .

  - `energy_input_cost`: Price of the energy input. Units: per energy_input_cost_units .
  - `energy_input_cost_units`: Unit of `energy_input_cost`, per a unit of the same quantity as `energy_input_units`, such as USD/GJ for an input in MMBtu.
  - `energy_input_type`: What an `EnergyInputCurve` takes in: `FUEL` the device burns, or `HEAT` it receives from outside, such as a steam turbine fed by a heat recovery steam generator.
  - `energy_input_units`: Unit of the energy input: heat content or fuel volume.
  - `power_units`: Unit basis a stored value is expressed in. COMPONENT_BASE: per-unit against a base the component records itself. NATURAL_UNITS: the quantity's own physical unit. No system-wide option: a value per-unitized against a shared base records that base on the component and rides as COMPONENT_BASE. Used in three scopes, each read against its own record rather than a document-wide table: a component's own `power_units` (against that component's `base_power`), a cost payload's own `power_units` (e.g. `CostCurve`, against the owning component's `base_power`), and a time series association's own `unit_system` (governing only that one series).
  - `startup_energy_input_offtake`: Energy input consumed during startup, as a curve in `energy_input_units`.
  - `value_curve`: A cost or energy input curve: function data plus a declaration of how to read its y axis. `INPUT_OUTPUT` reads y as the total `f(x)`, `INCREMENTAL` as the marginal rate `f'(x)`, and `AVERAGE_RATE` as the average `f(x)/x`; the three can express the same underlying function and are inter-convertible given `initial_input`. The `TIME_SERIES_*` variants are the time-varying equivalents. Which form to use follows the data source: bid stacks are incremental, total cost tables input-output, efficiency tables average rate.
  - `vom_cost`: A curve whose y values are the total input `f(x)` at production level `x` — currency per hour against MW in a cost curve, energy input per hour against MW in an energy input curve. The y axis is an absolute quantity, not a rate; use `IncrementalCurve` for marginal-rate data.
"""
Base.@kwdef struct EnergyInputCurve <: APIModel
    energy_input_cost::EnergyInputCurveEnergyInputCost
    energy_input_cost_units::String
    energy_input_type::Union{Absent, EnergyInputType, Nothing} = ABSENT
    energy_input_units::String
    power_units::UnitSystem
    startup_energy_input_offtake::Union{Absent, InputOutputCurve, Nothing} = ABSENT
    value_curve::ValueCurve
    variable_cost_type::String = "ENERGY_INPUT"
    vom_cost::InputOutputCurve
    additional_properties::Dict{String, Any} = Dict{String, Any}()
end
_decode(::Type{EnergyInputCurve}, value) = _decode(EnergyInputCurve, value, true)
function _decode(::Type{EnergyInputCurve}, _openapi_raw, _openapi_validate::Bool)
    _openapi_validate && _validate_schema(
        _SPEC,
        (
            resource="https://openapi.invalid/schema/external-51c57f44618e4da906cb.json",
            pointer="/\$defs/EnergyInputCurve",
        ),
        _openapi_raw,
        "decoding EnergyInputCurve";
        direction=:neutral,
    )
    _openapi_object = _object(_openapi_raw, "EnergyInputCurve")
    _openapi_field_energy_input_cost = _decode_zoned(
        EnergyInputCurveEnergyInputCost,
        _required(_openapi_object, "energy_input_cost", "EnergyInputCurve"),
        false,
    )
    _openapi_field_energy_input_cost_units = _decode_zoned(
        String,
        _required(_openapi_object, "energy_input_cost_units", "EnergyInputCurve"),
        false,
    )
    _openapi_field_energy_input_type =
        haskey(_openapi_object, "energy_input_type") ?
        _decode_zoned(
            Union{Absent, EnergyInputType, Nothing},
            _openapi_object["energy_input_type"],
            false,
        ) : ABSENT
    _openapi_field_energy_input_units = _decode_zoned(
        String,
        _required(_openapi_object, "energy_input_units", "EnergyInputCurve"),
        false,
    )
    _openapi_field_power_units = _decode_zoned(
        UnitSystem,
        _required(_openapi_object, "power_units", "EnergyInputCurve"),
        false,
    )
    _openapi_field_startup_energy_input_offtake =
        haskey(_openapi_object, "startup_energy_input_offtake") ?
        _decode_zoned(
            Union{Absent, InputOutputCurve, Nothing},
            _openapi_object["startup_energy_input_offtake"],
            false,
        ) : ABSENT
    _openapi_field_value_curve = _decode_zoned(
        ValueCurve,
        _required(_openapi_object, "value_curve", "EnergyInputCurve"),
        false,
    )
    _openapi_field_variable_cost_type = _decode_zoned(
        String,
        _required(_openapi_object, "variable_cost_type", "EnergyInputCurve"),
        false,
    )
    _openapi_field_vom_cost = _decode_zoned(
        InputOutputCurve,
        _required(_openapi_object, "vom_cost", "EnergyInputCurve"),
        false,
    )
    _openapi_additional_properties = Dict{String, Any}()
    for (_openapi_key, _openapi_item) in _openapi_object
        String(_openapi_key) in (
            "energy_input_cost",
            "energy_input_cost_units",
            "energy_input_type",
            "energy_input_units",
            "power_units",
            "startup_energy_input_offtake",
            "value_curve",
            "variable_cost_type",
            "vom_cost",
        ) && continue
        _openapi_additional_properties[String(_openapi_key)] =
            _decode_zoned(Any, _openapi_item, false)
    end
    return EnergyInputCurve(;
        energy_input_cost=_openapi_field_energy_input_cost,
        energy_input_cost_units=_openapi_field_energy_input_cost_units,
        energy_input_type=_openapi_field_energy_input_type,
        energy_input_units=_openapi_field_energy_input_units,
        power_units=_openapi_field_power_units,
        startup_energy_input_offtake=_openapi_field_startup_energy_input_offtake,
        value_curve=_openapi_field_value_curve,
        variable_cost_type=_openapi_field_variable_cost_type,
        vom_cost=_openapi_field_vom_cost,
        additional_properties=_openapi_additional_properties,
    )
end
function _encode_unvalidated(_openapi_value::EnergyInputCurve)
    _openapi_output = JSON.Object{String, Any}()
    _openapi_value.energy_input_cost isa Absent || (
        _openapi_output["energy_input_cost"] =
            _encode_unvalidated(_openapi_value.energy_input_cost)
    )
    _openapi_value.energy_input_cost_units isa Absent || (
        _openapi_output["energy_input_cost_units"] =
            _encode_unvalidated(_openapi_value.energy_input_cost_units)
    )
    _openapi_value.energy_input_type isa Absent || (
        _openapi_output["energy_input_type"] =
            _encode_unvalidated(_openapi_value.energy_input_type)
    )
    _openapi_value.energy_input_units isa Absent || (
        _openapi_output["energy_input_units"] =
            _encode_unvalidated(_openapi_value.energy_input_units)
    )
    _openapi_value.power_units isa Absent ||
        (_openapi_output["power_units"] = _encode_unvalidated(_openapi_value.power_units))
    _openapi_value.startup_energy_input_offtake isa Absent || (
        _openapi_output["startup_energy_input_offtake"] =
            _encode_unvalidated(_openapi_value.startup_energy_input_offtake)
    )
    _openapi_value.value_curve isa Absent ||
        (_openapi_output["value_curve"] = _encode_unvalidated(_openapi_value.value_curve))
    _openapi_value.variable_cost_type isa Absent || (
        _openapi_output["variable_cost_type"] =
            _encode_unvalidated(_openapi_value.variable_cost_type)
    )
    _openapi_value.vom_cost isa Absent ||
        (_openapi_output["vom_cost"] = _encode_unvalidated(_openapi_value.vom_cost))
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
_encode(_openapi_value::EnergyInputCurve) = _validate_schema(
    _SPEC,
    (
        resource="https://openapi.invalid/schema/external-51c57f44618e4da906cb.json",
        pointer="/\$defs/EnergyInputCurve",
    ),
    _encode_unvalidated(_openapi_value),
    "encoding EnergyInputCurve";
    direction=:neutral,
)

function _form_fields(_openapi_value::EnergyInputCurve)
    _openapi_output = Pair{String, Any}[]
    _openapi_value.energy_input_cost isa Absent ||
        push!(_openapi_output, "energy_input_cost" => _openapi_value.energy_input_cost)
    _openapi_value.energy_input_cost_units isa Absent || push!(
        _openapi_output,
        "energy_input_cost_units" => _openapi_value.energy_input_cost_units,
    )
    _openapi_value.energy_input_type isa Absent ||
        push!(_openapi_output, "energy_input_type" => _openapi_value.energy_input_type)
    _openapi_value.energy_input_units isa Absent ||
        push!(_openapi_output, "energy_input_units" => _openapi_value.energy_input_units)
    _openapi_value.power_units isa Absent ||
        push!(_openapi_output, "power_units" => _openapi_value.power_units)
    _openapi_value.startup_energy_input_offtake isa Absent || push!(
        _openapi_output,
        "startup_energy_input_offtake" => _openapi_value.startup_energy_input_offtake,
    )
    _openapi_value.value_curve isa Absent ||
        push!(_openapi_output, "value_curve" => _openapi_value.value_curve)
    _openapi_value.variable_cost_type isa Absent ||
        push!(_openapi_output, "variable_cost_type" => _openapi_value.variable_cost_type)
    _openapi_value.vom_cost isa Absent ||
        push!(_openapi_output, "vom_cost" => _openapi_value.vom_cost)
    append!(_openapi_output, collect(_openapi_value.additional_properties))
    return _openapi_output
end
