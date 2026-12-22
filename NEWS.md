# teal.picks 0.3.1.9003

### Bug fixes

* The badge summary tooltip now appears when hovering anywhere on the badge, not only over the summary text (#147).
* `as.picks()` no longer corrupts `choices_selected` containing delayed data such as `variable_choices()` (#156).
* A range selected in `values(ranged())` that matches no data is kept as a filter instead of being dropped (#44).

### Enhancements

* `is_categorical()` gains `keep_factors` and `keep_characters` arguments to select only `factor` or only `character` columns, e.g. to exclude identifiers such as `USUBJID` while keeping single-value factors such as `AGEU` (#100).
* `merge_srv()` and `tm_merge()` gain a `keep` argument to preserve extra columns of the merged datasets (#99).
* `picks_srv()` gains `clip_fixed` to omit fixed dataset prefixes (including dataset picks with one resolved choice) from the collapsed badge summary while keeping variables visible. For lists, clipping is automatic unless fixed dataset picks select multiple distinct datasets. The tooltip still shows the full selection, and dataset-only summaries are left unchanged (#144).

### Miscellaneous

* Use functions in `shinytest2` tests when creating an `AppDriver`.
* Add minimal height to empty summary picks to integrate better in UI (#150).
* teal.picks has moved to the pharmaverse GitHub organisation: https://github.com/pharmaverse/teal.picks.
* Appsilon becomes a core contributor and joins F. Hoffmann-La Roche AG as a copyright holder of teal.picks, working alongside the wider contributor community.

# teal.picks 0.3.1

### Enhancements

* Removes warning when `values(multiple = FALSE)` when `choices` and `selected` are the default function (#118).
* Export new helpers for module developers: `ensure_picks_datasets()` and `picks_datanames()` (#123).
* Set minimum version requirements for dependencies.

### Bug fixes

* Fixed the `fixed` attribute automatic value in `datasets()`, `variables()` and `values()` when single-choice is provided, but selected is different (#125).
* Warnings about explicit selection but delayed choices are triggered when resolving the issues (#117).
* `picks_ui()` works with lists and picks objects (#136).
* Suggested dependency `teal.transform` is no longer needed for running examples (#134).
* Merging keeps primary keys (#119).

# teal.picks 0.3.0

### Enhancements

* Fixed `variables` selection popup to show "Select all"/"Deselect all" when multiple selection is enabled.
* Adds assertion to check for specific elements of picks to API.
* Warnings from internal functions checking picks don't spill code (#109)

### Bug fixes

* Fixed a bug that crashes the `picks_srv` when datasets with labels that contain lists. Defaults to the choice name (#96).
* `merge_srv` keeps all `join_keys` of the data (#103).
* `merge_srv` assign the output to specified `output_name` (#101).
* Fixed warning appearing when labels attribute being used in datasets.

# teal.picks 0.2.0

### Miscellaneous

* `variables()` allows for custom `allow-clear` options to be set by user without being overwritten.
* Improve badge border and looks.
* Update maintainer.

# teal.picks 0.1.0

### New Features

* Added `picks()`, `datasets()`, `variables()`, and `values()` functions for defining hierarchical data selections (dataset -> variable -> value).
* Added `picks_ui()` and `picks_srv()` Shiny modules for interactive selection widgets with badge drop-down UI.
* Added `resolver()` to resolve delayed and dynamic choices using `tidyselect` expressions and predicate functions.
* Added `merge_srv()` for merging multiple datasets based on picks selections, with automatic join key detection and conflict resolution.
* Added `tm_merge()` teal module for interactive dataset merging with generated R code.
* Added `as.picks()` for converting `teal.transform::data_extract_spec` objects to picks.
* Added `teal_transform_filter()` for creating filter transformers from picks selections.
* Added `is_categorical()` `tidyselect` helper for selecting categorical variables with cardinality constraints.

### Miscellaneous

* Initial public release.
