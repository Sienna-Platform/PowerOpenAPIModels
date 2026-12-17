# SynchronousCondenserControlMode

Control mode of a synchronous condenser. `UNDEFINED` leaves the mode unspecified; `FIXED` holds the reactive power at `reactive_power_setpoint`. `VOLTAGE` holds the voltage magnitude of the regulated bus at the `voltage_setpoint` of that bus. `REACTIVE_PLANT`, `REACTIVE_VSC` and `REACTIVE_FACTS` regulate a plant's, a voltage-source-converter terminal's, or a FACTS device's reactive quantity at the regulated bus and use `reactive_power_range_limits`.

## Allowed values
- `UNDEFINED`
- `FIXED`
- `VOLTAGE`
- `REACTIVE_PLANT`
- `REACTIVE_VSC`
- `REACTIVE_FACTS`
