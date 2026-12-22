# Analyse selectors and concludes a merge parameters

Analyse selectors and concludes a merge parameters

## Usage

``` r
.merge_summary_list(selectors, join_keys, output_name, keep = list())
```

## Arguments

- keep:

  (`named list` of `picks`) resolved `picks` whose variables are added
  to `ANL`. Only datasets selected in `selectors` are considered and
  `values` are ignored. They are silently appended after `selectors`
  (with internal names) so `selectors` variables have priority when
  renaming.

## Value

list containing:

- mapping (`named list`) containing selected values in each selector.
  This `mapping` is sorted according to correct datasets merge order.
  `variables` contains names of the variables in `ANL`

- join_keys (`join_keys`) updated `join_keys` containing keys of `ANL`
