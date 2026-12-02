#' Find the species itis
#'
#' Filters the Summary data to find species stock information
#'
#' @param itis Numeric vector. Species itis code (Default = NULL, all species)
#' @param stock Vector. Either a character string or numeric in which to use to search for stock name or stock id
#'
#' @return  data frame
#' \item{stock_name}{Full name of stock}
#' \item{jurisdiction}{Management council}
#' \item{itis}{species itis code}
#' \item{stock_id}{stock id code}
#'
#' @importFrom rlang .data
#'
#' @examples
#' # Get ITIS info for Atlantic Cod, (ITIS code = 164712)
#' get_species_itis(stock = "Atlantic cod")
#' get_species_itis(stock = "cod")
#' get_species_itis(itis = 172419)
#' # Get ITIS info for a specific cod stock
#' get_species_itis(stock = "12805")
#' get_species_itis(stock = 12805)
#' # Get ITIS for multiple stocks or itis codes
#' get_species_itis(stock = c(12805,10701))
#' get_species_itis(itis = c(172419,164712))
#' @export

get_species_itis <- function(itis = NULL, stock = NULL) {
  # Error check for metric names
  itis_code <- itis
  if (is.null(itis_code) & is.null(stock)) {
    return(
      "If you do not know the `itis` code then please enter a value for the `stock` argument. A character string of any part of the stock name.  eg stock = \"Albacore\", stock = \"Cape Cod\""
    )
  }

  # If itis code and numeric stock id
  if (!is.null(itis_code) && !is.null(stock) && is.numeric(stock)) {
    res <- stocksmart::stock_assessment_summary |>
      dplyr::filter(itis %in% itis_code, stock_id %in% stock) |>
      dplyr::distinct(
        stock_name,
        jurisdiction,
        itis,
        stock_id
      )
    # An itis code is passed, fild all stocks
  } else if (!is.null(itis_code) && !is.null(stock) && !is.numeric(stock)) {
    res <- stocksmart::stock_assessment_summary |>
      dplyr::filter(
        itis %in% itis_code,
        (grepl(paste(stock, collapse = "|"), stock_name) | stock_id %in% stock)
      ) |>
      dplyr::distinct(
        stock_name,
        jurisdiction,
        itis,
        stock_id
      )
  } else if (!is.null(itis_code) && is.null(stock)) {
    res <- stocksmart::stock_assessment_summary |>
      dplyr::filter(itis %in% itis_code) |>
      dplyr::distinct(
        stock_name,
        jurisdiction,
        itis,
        stock_id
      )

    # NULL itis but either stock id or character vector
    # This is more of a way to id an itis code
  } else if (is.null(itis_code) && !is.null(stock)) {
    res <- stocksmart::stock_assessment_summary |>
      dplyr::filter(
        (grepl(paste(stock, collapse = "|"), stock_name) | stock_id %in% stock)
      ) |>
      dplyr::distinct(
        stock_name,
        jurisdiction,
        itis,
        stock_id
      )
  }

  return(res)
}
