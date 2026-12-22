# Merge module

Example [`teal::module`](https://rdrr.io/pkg/teal/man/teal_modules.html)
containing interactive inputs and displaying results of merge.

## Usage

``` r
tm_merge(label = "merge-module", picks, keep = list(), transformators = list())
```

## Arguments

- label:

  (`character(1)`) Label shown in the navigation item for the module or
  module group. For
  [`modules()`](https://rdrr.io/pkg/teal/man/teal_modules.html) defaults
  to `"root"`. See `Details`.

- picks:

  (`list` of `picks`) Selection to be used for merging.

- keep:

  (`list`) Extra columns to preserve in the merged dataset. Each element
  can be:

  - A `picks` object (resolved against `data` inside `merge_srv`), e.g.
    `picks(datasets("ADSL", "ADSL"), variables(tidyselect::everything(), tidyselect::everything(), multiple = TRUE))`

  - A `reactive` expression returning a resolved `picks` object

  Kept selections only add columns: their
  [`values()`](https://pharmaverse.github.io/teal.picks/reference/picks.md)
  are ignored (no rows are filtered) and datasets not selected in
  `picks` are ignored (no extra datasets are joined). Default is
  [`list()`](https://rdrr.io/r/base/list.html) which keep nothing extra.

- transformators:

  (`list` of `teal_transform_module`) that will be applied to transform
  module's data input. To learn more check
  [`vignette("transform-input-data", package = "teal")`](https://cran.rstudio.com/web/packages/teal/vignettes/transform-input-data.html).

## Value

A [`teal::module`](https://rdrr.io/pkg/teal/man/teal_modules.html)
object that merges datasets based on user selections and displays the
results.

## Examples

``` r
library(teal)
#> Loading required package: teal.slice
#> 
#> You are using teal version 1.2.1
#> 
#> Attaching package: ‘teal’
#> The following objects are masked from ‘package:teal.slice’:
#> 
#>     as.teal_slices, teal_slices

data <- within(teal.data::teal_data(), {
  iris <- iris
  mtcars <- mtcars
})

app <- init(
  data = data,
  modules = modules(
    modules(
      label = "Testing modules",
      tm_merge(
        label = "non adam",
        picks = list(
          a = picks(
            datasets("iris", "iris"),
            variables(
              choices = c("Sepal.Length", "Species"),
              selected = "Sepal.Length"
            ),
            values()
          )
        )
      ),
      tm_merge(
        label = "keep all columns",
        picks = list(
          a = picks(datasets("iris", "iris"), variables(multiple = TRUE))
        ),
        keep = list(
          all = picks(
            datasets("iris", "iris"),
            variables(tidyselect::everything(), tidyselect::everything(), multiple = TRUE)
          )
        )
      )
    )
  )
)
if (interactive()) {
  shinyApp(app$ui, app$server, enableBookmarking = "server")
}
```
