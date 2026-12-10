# Convert data_extract_spec to picks

**\[experimental\]** Helper functions to ease transition between
[`teal.transform::data_extract_spec()`](https://rdrr.io/pkg/teal.transform/man/data_extract_spec.html)
and
[`picks()`](https://pharmaverse.github.io/teal.picks/reference/picks.md).

## Usage

``` r
as.picks(x, quiet = FALSE)

teal_transform_filter(x, label = "Filter")
```

## Arguments

- x:

  (`data_extract_spec`, `select_spec`, `choices_selected`,
  `filter_spec`) object to convert to
  [`picks`](https://pharmaverse.github.io/teal.picks/reference/picks.md)

- quiet:

  (`logical(1)`) whether to suppress warnings about non-convertible
  elements.

- label:

  (`character(1)`) Label of the module.

## Value

A `picks` object when conversion is possible, otherwise `NULL` with a
warning (if `quiet = FALSE`).

## Details

With introduction of
[`picks`](https://pharmaverse.github.io/teal.picks/reference/picks.md),
[`data_extract_spec`](https://rdrr.io/pkg/teal.transform/man/data_extract_spec.html)
will no longer serve a primary tool to define variable choices and
default selection in teal-modules and eventually
[`data_extract_spec`](https://rdrr.io/pkg/teal.transform/man/data_extract_spec.html)
will be deprecated. To ease the transition to the new tool, we provide
`as.picks` method which can handle 1:1 conversion from
[`data_extract_spec`](https://rdrr.io/pkg/teal.transform/man/data_extract_spec.html)
to
[`picks`](https://pharmaverse.github.io/teal.picks/reference/picks.md).
Unfortunately, when
[`data_extract_spec`](https://rdrr.io/pkg/teal.transform/man/data_extract_spec.html)
contains
[`filter_spec`](https://rdrr.io/pkg/teal.transform/man/filter_spec.html)
then `as.picks` is unable to provide reliable
[`picks`](https://pharmaverse.github.io/teal.picks/reference/picks.md)
equivalent.

## Examples

``` r

# convert des with eager select_spec

if (requireNamespace("teal.transform", quietly = TRUE)) {
  as.picks(
    teal.transform::data_extract_spec(
      dataname = "iris",
      teal.transform::select_spec(
        choices = c("Sepal.Length", "Sepal.Width", "Species"),
        selected = c("Sepal.Length", "Species"),
        multiple = TRUE,
        ordered = TRUE
      )
    )
  )

  # convert des with delayed select_spec
  as.picks(
    teal.transform::data_extract_spec(
      dataname = "iris",
      teal.transform::select_spec(
        choices = teal.transform::variable_choices("iris"),
        selected = teal.transform::first_choice(),
        multiple = TRUE,
        ordered = TRUE
      )
    )
  )

  as.picks(
    teal.transform::data_extract_spec(
      dataname = "iris",
      teal.transform::select_spec(
        choices = teal.transform::variable_choices(
          "iris",
          subset = function(data) names(Filter(is.numeric, data))
        ),
        selected = teal.transform::first_choice(),
        multiple = TRUE,
        ordered = TRUE
      )
    )
  )

  # convert delayed choices_selected
  as.picks(
    teal.transform::choices_selected(
      choices = teal.transform::variable_choices("iris", subset = c("Sepal.Length", "Species")),
      selected = "Species"
    )
  )
}
#> Warning: variables has eager choices (character) while datasets has dynamic choices. It is not guaranteed that explicitly defined choices will be a subset of data selected in a previous element.
#>  <variables>
#>    choices: Sepal.Length, Species
#>    selected: Species
#>    multiple=FALSE, ordered=FALSE, fixed=FALSE, allow-clear=FALSE
# teal_transform_module build on teal.transform

teal_transform_filter(
  teal.transform::data_extract_spec(
    dataname = "iris",
    filter = teal.transform::filter_spec(
      vars = "Species",
      choices = c("setosa", "versicolor", "virginica"),
      selected = c("setosa", "versicolor")
    )
  )
)
#> [[1]]
#> $ui
#> function(id) {
#>         ns <- NS(id)
#>         picks_ui(ns("transformer"), picks = x, container = div)
#>       }
#> <environment: 0x5e59715256a0>
#> 
#> $server
#> function (id, data) 
#> {
#>     data_out <- server(id, data)
#>     if (inherits(data_out, "reactive.event")) {
#>         warning("teal_transform_module() ", "Using eventReactive in teal_transform module server code should be avoided as it ", 
#>             "may lead to unexpected behavior. See the vignettes for more information  ", 
#>             "(`vignette(\"transform-input-data\", package = \"teal\")`).", 
#>             call. = FALSE)
#>     }
#>     decorate_err_msg(assert_reactive(data_out), pre = sprintf("From: 'teal_transform_module()':\nA 'teal_transform_module' with \"%s\" label:", 
#>         label), post = "Please make sure that this module returns a 'reactive` object containing 'teal_data' class of object.")
#> }
#> <bytecode: 0x5e597152b4e0>
#> <environment: 0x5e5970a56460>
#> 
#> attr(,"label")
#> [1] "Filter"
#> attr(,"datanames")
#> [1] "all"
#> attr(,"class")
#> [1] "teal_transform_module" "teal_data_module"     
#> 

teal_transform_filter(
  picks(
    datasets(choices = "iris", select = "iris"),
    variables(choices = "Species", "Species"),
    values(
      choices = c("setosa", "versicolor", "virginica"),
      selected = c("setosa", "versicolor")
    )
  )
)
#> $ui
#> function(id) {
#>         ns <- NS(id)
#>         picks_ui(ns("transformer"), picks = x, container = div)
#>       }
#> <environment: 0x5e597003f800>
#> 
#> $server
#> function (id, data) 
#> {
#>     data_out <- server(id, data)
#>     if (inherits(data_out, "reactive.event")) {
#>         warning("teal_transform_module() ", "Using eventReactive in teal_transform module server code should be avoided as it ", 
#>             "may lead to unexpected behavior. See the vignettes for more information  ", 
#>             "(`vignette(\"transform-input-data\", package = \"teal\")`).", 
#>             call. = FALSE)
#>     }
#>     decorate_err_msg(assert_reactive(data_out), pre = sprintf("From: 'teal_transform_module()':\nA 'teal_transform_module' with \"%s\" label:", 
#>         label), post = "Please make sure that this module returns a 'reactive` object containing 'teal_data' class of object.")
#> }
#> <bytecode: 0x5e597152b4e0>
#> <environment: 0x5e596d68b530>
#> 
#> attr(,"label")
#> [1] "Filter"
#> attr(,"datanames")
#> [1] "all"
#> attr(,"class")
#> [1] "teal_transform_module" "teal_data_module"     
```
