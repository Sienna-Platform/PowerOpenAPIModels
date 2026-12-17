# ScalarTimeSeriesReference

Reference to a stored time series of a scalar value.

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**`association_id`** | **`Int64`** | Store-minted id of the time series association whose values supply this value over time. Resolved against the accompanying time series store on read; minted by that store and meaningful only against it, never assigned by a document producer. | [required]
