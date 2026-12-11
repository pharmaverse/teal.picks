# teal.picks

[![CRAN
Version](https://www.r-pkg.org/badges/version/teal.picks?color=green)](https://cran.r-project.org/package=teal.picks)
[![Total
Downloads](http://cranlogs.r-pkg.org/badges/grand-total/teal.picks?color=green)](https://cran.r-project.org/package=teal.picks)
[![Last Month
Downloads](http://cranlogs.r-pkg.org/badges/last-month/teal.picks?color=green)](https://cran.r-project.org/package=teal.picks)
[![Last Week
Downloads](http://cranlogs.r-pkg.org/badges/last-week/teal.picks?color=green)](https://cran.r-project.org/package=teal.picks)

[![Check
🛠](https://github.com/pharmaverse/teal.picks/actions/workflows/check.yaml/badge.svg)](https://pharmaverse.github.io/teal.picks/main/unit-test-report/)
[![Docs
📚](https://github.com/pharmaverse/teal.picks/actions/workflows/docs.yaml/badge.svg)](https://pharmaverse.github.io/teal.picks/)
[![Code Coverage
📔](https://raw.githubusercontent.com/pharmaverse/teal.picks/_xml_coverage_reports/data/main/badge.svg)](https://pharmaverse.github.io/teal.picks/main/coverage-report/)

![GitHub
forks](https://img.shields.io/github/forks/pharmaverse/teal.picks?style=social)![GitHub
repo
stars](https://img.shields.io/github/stars/pharmaverse/teal.picks?style=social)

![GitHub commit
activity](https://img.shields.io/github/commit-activity/m/pharmaverse/teal.picks)![GitHub
contributors](https://img.shields.io/github/contributors/pharmaverse/teal.picks)![GitHub
last
commit](https://img.shields.io/github/last-commit/pharmaverse/teal.picks)![GitHub
pull
requests](https://img.shields.io/github/issues-pr/pharmaverse/teal.picks)![GitHub
repo
size](https://img.shields.io/github/repo-size/pharmaverse/teal.picks)![GitHub
language
count](https://img.shields.io/github/languages/count/pharmaverse/teal.picks)[![Project
Status: Active – The project has reached a stable, usable state and is
being actively
developed.](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active)
[![Current
Version](https://img.shields.io/github/r-package/v/pharmaverse/teal.picks/main?color=purple&label=package%20version)](https://github.com/pharmaverse/teal.picks/tree/main)
[![Open
Issues](https://img.shields.io/github/issues-raw/pharmaverse/teal.picks?color=red&label=open%20issues)](https://github.com/pharmaverse/teal.picks/issues?q=is%3Aissue+is%3Aopen+sort%3Aupdated-desc)

`teal.picks` is an `R` package used in the development of
[`teal`](https://pharmaverse.github.io/teal/) applications. It provides:

- a hierarchical **choices / selected** model for datasets, variables,
  and values in a Shiny session, with optional **tidyselect** support
  for dynamic choices,
- `picks_ui` and `picks_srv` modules to collect those selections
  interactively,
- `merge_srv` and `tm_merge` to merge `teal` data according to user
  picks,
- conversion helpers such as `as.picks` to align with `teal.transform`
  objects.

teal.picks is developed by [Roche](https://www.roche.com/),
[Appsilon](https://www.appsilon.com), and the wider open-source
community. [Roche](https://www.roche.com/) and
[Appsilon](https://www.appsilon.com) are copyright holders of the
project, which is hosted in the [pharmaverse](https://pharmaverse.org)
GitHub organisation.

## Installation

\
[`install.packages`](https://rdrr.io/r/utils/install.packages.html)`(``'teal.picks'``)`

Alternatively, you might want to use the development version.

\
`# install.packages("pak")`\
`pak``::`[`pak`](https://pak.r-lib.org/reference/pak.html)`(``"pharmaverse/teal.picks"``)`

## Usage

See the [package
reference](https://pharmaverse.github.io/teal.picks/latest-tag/reference/index.html)
for full documentation.

Below is a minimal illustration of defining a `picks` specification
(datasets, then variables; optional
[`values()`](https://pharmaverse.github.io/teal.picks/reference/picks.md)
when needed):

\
[`library`](https://rdrr.io/r/base/library.html)`(`[`teal.picks`](https://github.com/pharmaverse/teal.picks/)`)`\
\
`my_picks`` ``<-`` `[`picks`](https://pharmaverse.github.io/teal.picks/reference/picks.md)`(`\
`  `[`datasets`](https://pharmaverse.github.io/teal.picks/reference/picks.md)`(``choices ``=`` `[`c`](https://rdrr.io/r/base/c.html)`(``"iris"``, ``"mtcars"``)``)``,`\
`  `[`variables`](https://pharmaverse.github.io/teal.picks/reference/picks.md)`(`\
`    choices ``=`` ``tidyselect``::`[`everything`](https://tidyselect.r-lib.org/reference/everything.html)`(``)``,`\
`    selected ``=`` ``1L``,`\
`    multiple ``=`` ``TRUE`\
`  ``)`\
`)`

Wire `my_picks` into `picks_ui` / `picks_srv` with a reactive
`teal_data` object, or use `tm_merge` inside a
[`teal::init()`](https://rdrr.io/pkg/teal/man/init.html) application.
Full patterns are documented on the package site.

## Getting help

If you encounter a bug or have a feature request, please file an issue.
For questions, discussions, and staying up to date, please use the
`teal` channel in the [`pharmaverse` slack
workspace](https://pharmaverse.slack.com).

## Acknowledgment

teal.picks was created at [Roche](https://www.roche.com/) and is
developed together with [Appsilon](https://www.appsilon.com) and the
wider open-source community. Thank you to everyone who has contributed
code, reported an issue, improved the documentation, or built a module.
To get involved, explore the [open
issues](https://github.com/pharmaverse/teal.picks/issues) or join the
\#teal channel in the [pharmaverse
Slack](https://pharmaverse.slack.com/).
