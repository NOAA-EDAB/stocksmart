# Pull real-time species stock data directly from StockSMART API

Pulls data defined by stock directly to obtain current data. For those
who don't want to reinstall the package to get most recent data

## Usage

``` r
get_species_stock_data(itis = NULL, stock = NULL)
```

## Arguments

- itis:

  Numeric vector. Species itis code (Default = NULL, all species)

- stock:

  Character vector. String in which to use to search for stock

## Value

list of two data frames

- stock_ts:

  data frame of time series data. Same format as bundled
  [stock_assessment_data](https://noaa-edab.github.io/stocksmart/reference/stock_assessment_data.md)

- stock_refs:

  data frame of summary stats. Same format as bundled
  [stock_assessment_summary](https://noaa-edab.github.io/stocksmart/reference/stock_assessment_summary.md)
