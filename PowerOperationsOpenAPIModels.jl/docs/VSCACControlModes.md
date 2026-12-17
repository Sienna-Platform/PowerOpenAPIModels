# VSCACControlModes

AC-side control mode of a voltage-source-converter (VSC) terminal. UNDEFINED: the input data gives no mode, and no mode-selected setpoint is required. AC_REACTIVE_POWER: converter holds its reactive power injection at its reactive power setpoint. AC_POWER_FACTOR: converter holds the power factor of its AC injection at its power factor setpoint. AC_VOLTAGE: converter holds the voltage magnitude of its regulated AC bus at the `voltage_setpoint` of that bus.

## Allowed values
- `UNDEFINED`
- `AC_REACTIVE_POWER`
- `AC_POWER_FACTOR`
- `AC_VOLTAGE`
