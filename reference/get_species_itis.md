# Find the species itis

Filters the Summary data to find species stock information

## Usage

``` r
get_species_itis(itis = NULL, stock = NULL)
```

## Arguments

- itis:

  Numeric vector. Species itis code (Default = NULL, all species)

- stock:

  Vector. Either a character string or numeric in which to use to search
  for stock name or stock id

## Value

data frame

- stock_name:

  Full name of stock

- jurisdiction:

  Management council

- itis:

  species itis code

- stock_id:

  stock id code

## Examples

``` r
# Get ITIS info for Atlantic Cod, (ITIS code = 164712)
get_species_itis(stock = "Atlantic cod")
#> # A tibble: 6 × 4
#>   stock_name                           jurisdiction   itis stock_id
#>   <chr>                                <chr>         <dbl>    <dbl>
#> 1 Atlantic cod - Eastern Georges Bank  NEFMC        164712    12805
#> 2 Atlantic cod - Eastern Gulf of Maine NEFMC        164712    17281
#> 3 Atlantic cod - Georges Bank          NEFMC        164712    10509
#> 4 Atlantic cod - Gulf of Maine         NEFMC        164712    10508
#> 5 Atlantic cod - Southern New England  NEFMC        164712    17282
#> 6 Atlantic cod - Western Gulf of Maine NEFMC        164712    17280
get_species_itis(stock = "cod")
#> # A tibble: 12 × 4
#>    stock_name                           jurisdiction   itis stock_id
#>    <chr>                                <chr>         <dbl>    <dbl>
#>  1 Atlantic cod - Eastern Georges Bank  NEFMC        164712    12805
#>  2 Atlantic cod - Eastern Gulf of Maine NEFMC        164712    17281
#>  3 Atlantic cod - Georges Bank          NEFMC        164712    10509
#>  4 Atlantic cod - Gulf of Maine         NEFMC        164712    10508
#>  5 Atlantic cod - Southern New England  NEFMC        164712    17282
#>  6 Atlantic cod - Western Gulf of Maine NEFMC        164712    17280
#>  7 Pacific cod - Aleutian Islands       NPFMC        164711    12745
#>  8 Pacific cod - Bering Sea             NPFMC        164711    12746
#>  9 Pacific cod - Gulf of Alaska         NPFMC        164711    10506
#> 10 Cowcod - Southern California         PFMC         166754    10443
#> 11 Lingcod - Northern Pacific Coast     PFMC         167116    12194
#> 12 Lingcod - Southern Pacific Coast     PFMC         167116    12195
get_species_itis(itis = 172419)
#> # A tibble: 3 × 4
#>   stock_name                jurisdiction   itis stock_id
#>   <chr>                     <chr>         <dbl>    <dbl>
#> 1 Albacore - North Atlantic Atlantic HMS 172419    10950
#> 2 Albacore - South Pacific  WPFMC        172419    11688
#> 3 Albacore - North Pacific  WPFMC        172419    11682
# Get ITIS info for a specific cod stock
get_species_itis(stock = "12805")
#> # A tibble: 1 × 4
#>   stock_name                          jurisdiction   itis stock_id
#>   <chr>                               <chr>         <dbl>    <dbl>
#> 1 Atlantic cod - Eastern Georges Bank NEFMC        164712    12805
get_species_itis(stock = 12805)
#> # A tibble: 1 × 4
#>   stock_name                          jurisdiction   itis stock_id
#>   <chr>                               <chr>         <dbl>    <dbl>
#> 1 Atlantic cod - Eastern Georges Bank NEFMC        164712    12805
# Get ITIS for multiple stocks or itis codes
get_species_itis(stock = c(12805,10701))
#> # A tibble: 2 × 4
#>   stock_name                          jurisdiction    itis stock_id
#>   <chr>                               <chr>          <dbl>    <dbl>
#> 1 Atlantic cod - Eastern Georges Bank NEFMC         164712    12805
#> 2 Spiny dogfish - Atlantic Coast      NEFMC / MAFMC 160617    10701
get_species_itis(itis = c(172419,164712))
#> # A tibble: 9 × 4
#>   stock_name                           jurisdiction   itis stock_id
#>   <chr>                                <chr>         <dbl>    <dbl>
#> 1 Albacore - North Atlantic            Atlantic HMS 172419    10950
#> 2 Atlantic cod - Eastern Georges Bank  NEFMC        164712    12805
#> 3 Atlantic cod - Eastern Gulf of Maine NEFMC        164712    17281
#> 4 Atlantic cod - Georges Bank          NEFMC        164712    10509
#> 5 Atlantic cod - Gulf of Maine         NEFMC        164712    10508
#> 6 Atlantic cod - Southern New England  NEFMC        164712    17282
#> 7 Atlantic cod - Western Gulf of Maine NEFMC        164712    17280
#> 8 Albacore - South Pacific             WPFMC        172419    11688
#> 9 Albacore - North Pacific             WPFMC        172419    11682
```
