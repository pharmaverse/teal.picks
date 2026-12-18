make_test_picks <- function() {
  list(
    iris_pick = picks(
      datasets(choices = "iris", selected = "iris"),
      variables(choices = "Sepal.Length", selected = "Sepal.Length")
    )
  )
}

make_test_keep <- function() {
  picks(
    datasets("iris", "iris"),
    variables(tidyselect::everything(), tidyselect::everything(), multiple = TRUE)
  )
}

call_ui <- function(module, id = "test") {
  do.call(module$ui, c(list(id = id), module$ui_args))
}

describe("tm_merge", {
  it("returns a teal_module", {
    result <- tm_merge(picks = make_test_picks())
    expect_s3_class(result, "teal_module")
  })

  it("returns a module with the default label", {
    result <- tm_merge(picks = make_test_picks())
    expect_identical(result$label, "merge-module")
  })

  it("returns a module with a custom label", {
    result <- tm_merge(label = "my-merge", picks = make_test_picks())
    expect_identical(result$label, "my-merge")
  })

  it("returns a module with picks passed to ui_args", {
    test_picks <- make_test_picks()
    result <- tm_merge(picks = test_picks)
    expect_identical(result$ui_args$picks, test_picks)
  })

  it("returns a module with picks passed to server_args", {
    test_picks <- make_test_picks()
    result <- tm_merge(picks = test_picks)
    expect_identical(result$server_args$picks, test_picks)
  })

  it("returns a module with empty transformators by default", {
    result <- tm_merge(picks = make_test_picks())
    expect_identical(result$transformators, list())
  })

  it("returns a module with custom transformators when provided", {
    dummy_transformator <- list(
      teal::teal_transform_module(
        label = "t",
        ui = function(id) NULL,
        server = function(id, data) data
      )
    )
    result <- tm_merge(
      picks = make_test_picks(),
      transformators = dummy_transformator
    )
    expect_identical(result$transformators, dummy_transformator)
  })

  it("returns a module with empty keep in server_args by default", {
    result <- tm_merge(picks = make_test_picks())
    expect_identical(result$server_args$keep, list())
  })

  it("returns a module with keep passed to server_args only", {
    test_keep <- list(iris_all = make_test_keep())
    result <- tm_merge(picks = make_test_picks(), keep = test_keep)
    expect_identical(result$server_args$keep, test_keep)
    expect_null(result$ui_args$keep)
  })

  it("throws when keep is not a list of picks", {
    expect_error(tm_merge(picks = make_test_picks(), keep = list(a = "Species")), "keep")
    expect_error(tm_merge(picks = make_test_picks(), keep = make_test_keep()), "keep")
  })

  it("accepts an unnamed list of picks as keep", {
    expect_no_error(tm_merge(picks = make_test_picks(), keep = list(make_test_keep())))
    expect_no_error(tm_merge(picks = make_test_picks(), keep = list(make_test_keep(), make_test_keep())))
  })

  it("allows keep names used in picks", {
    expect_no_error(tm_merge(picks = make_test_picks(), keep = list(iris_pick = make_test_keep())))
  })
})

describe("tm_merge server", {
  make_test_teal_data <- function() {
    within(teal.data::teal_data(), iris <- iris)
  }

  it("merged data contains the columns of keep", {
    test_picks <- make_test_picks()
    test_keep <- list(iris_all = make_test_keep())
    data <- make_test_teal_data()
    module <- tm_merge(picks = test_picks, keep = test_keep)
    shiny::testServer(
      module$server,
      args = c(list(data = shiny::reactive(data)), module$server_args),
      expr = {
        expect_identical(session$returned()[["anl"]], iris)
        expect_false(grepl("iris_all", session$output$mapped, fixed = TRUE))
        expect_true(grepl("Species", session$output$table_merged, fixed = TRUE))
      }
    )
  })

  it("merged data contains the columns of keep when keep names are used in picks", {
    test_picks <- make_test_picks()
    module <- tm_merge(picks = test_picks, keep = list(iris_pick = make_test_keep()))
    shiny::testServer(
      module$server,
      args = c(list(data = shiny::reactive(make_test_teal_data())), module$server_args),
      expr = {
        expect_identical(session$returned()[["anl"]], iris)
      }
    )
  })

  it("merged data contains the columns of an unnamed keep", {
    module <- tm_merge(picks = make_test_picks(), keep = list(make_test_keep()))
    shiny::testServer(
      module$server,
      args = c(list(data = shiny::reactive(make_test_teal_data())), module$server_args),
      expr = {
        expect_identical(session$returned()[["anl"]], iris)
      }
    )
  })

  it("merged data contains only picks columns without keep", {
    test_picks <- make_test_picks()
    data <- make_test_teal_data()
    module <- tm_merge(picks = test_picks)
    shiny::testServer(
      module$server,
      args = c(list(data = shiny::reactive(data)), module$server_args),
      expr = {
        expect_identical(names(session$returned()[["anl"]]), "Sepal.Length")
      }
    )
  })

  it("initializes without error", {
    test_picks <- make_test_picks()
    data <- make_test_teal_data()
    expect_no_error(
      shiny::testServer(
        tm_merge(picks = test_picks)$server,
        args = list(data = shiny::reactive(data), picks = test_picks),
        expr = {}
      )
    )
  })

  it("output$mapped renders YAML containing the selected variable names", {
    test_picks <- make_test_picks()
    data <- make_test_teal_data()
    shiny::testServer(
      tm_merge(picks = test_picks)$server,
      args = list(data = shiny::reactive(data), picks = test_picks),
      expr = {
        expect_true(grepl("Sepal.Length", session$output$mapped, fixed = TRUE))
      }
    )
  })

  it("output$src contains the selected variable name", {
    test_picks <- make_test_picks()
    data <- make_test_teal_data()
    shiny::testServer(
      tm_merge(picks = test_picks)$server,
      args = list(data = shiny::reactive(data), picks = test_picks),
      expr = {
        expect_true(
          grepl("Sepal.Length", session$output$src, fixed = TRUE)
        )
      }
    )
  })

  it("output$table_merged renders an HTML table containing selected variables", {
    test_picks <- make_test_picks()
    data <- make_test_teal_data()
    shiny::testServer(
      tm_merge(picks = test_picks)$server,
      args = list(data = shiny::reactive(data), picks = test_picks),
      expr = {
        expect_true(grepl("Sepal.Length", session$output$table_merged, fixed = TRUE))
      }
    )
  })

  it("server handles multiple picks from separate datasets with join keys", {
    data <- teal.data::teal_data()
    data <- within(data, {
      adsl <- data.frame(studyid = "A", usubjid = c("1", "2"), age = c(30, 40))
      adae <- data.frame(studyid = "A", usubjid = c("1", "2"), AVAL = c(1.5, 2.5))
    })
    teal.data::join_keys(data) <- teal.data::join_keys(
      teal.data::join_key("adsl", "adsl", c("studyid", "usubjid")),
      teal.data::join_key("adae", "adae", c("studyid", "usubjid")),
      teal.data::join_key("adsl", "adae", c("studyid", "usubjid"))
    )
    test_picks <- list(
      adsl_pick = picks(datasets("adsl", "adsl"), variables("age", "age")),
      adae_pick = picks(datasets("adae", "adae"), variables("AVAL", "AVAL"))
    )
    shiny::testServer(
      tm_merge(picks = test_picks)$server,
      args = list(data = shiny::reactive(data), picks = test_picks),
      expr = {
        result <- session$returned()
        anl <- result[["anl"]]
        expect_s3_class(anl, "data.frame")
        expect_true("age" %in% names(anl))
        expect_true("AVAL" %in% names(anl))
        expect_equal(nrow(anl), 2L)
        expect_equal(sort(anl$age), c(30, 40))
        expect_equal(sort(anl$AVAL), c(1.5, 2.5))
      }
    )
  })
})

describe("tm_merge ui", {
  it("returns a shiny tag", {
    ui <- call_ui(tm_merge(picks = make_test_picks()))
    checkmate::expect_multi_class(ui, c("shiny.tag", "shiny.tag.list"))
  })

  it("renders one panel per pick", {
    test_picks <- list(
      sepal_pick = picks(
        datasets("iris", "iris"),
        variables("Sepal.Length", "Sepal.Length")
      ),
      species_pick = picks(
        datasets("iris", "iris"),
        variables("Species", "Species")
      )
    )
    ui <- call_ui(tm_merge(picks = test_picks))
    page <- rvest::read_html(as.character(ui))
    expect_length(rvest::html_elements(page, ".col-auto"), 2L)
  })

  it("labels each panel with the pick name", {
    test_picks <- list(
      sepal_pick = picks(
        datasets("iris", "iris"),
        variables("Sepal.Length", "Sepal.Length")
      ),
      species_pick = picks(
        datasets("iris", "iris"),
        variables("Species", "Species")
      )
    )
    ui <- call_ui(tm_merge(picks = test_picks))
    page <- rvest::read_html(as.character(ui))
    labels <- rvest::html_text(rvest::html_elements(page, "label"))
    expect_true("sepal_pick" %in% labels)
    expect_true("species_pick" %in% labels)
  })

  it("doesn't render inputs for keep", {
    ui <- call_ui(tm_merge(picks = make_test_picks(), keep = list(iris_all = make_test_keep())))
    page <- rvest::read_html(as.character(ui))
    expect_length(rvest::html_elements(page, ".col-auto"), 1L)
    expect_false(grepl("iris_all", as.character(ui), fixed = TRUE))
  })

  it("includes the join_keys output element", {
    ui <- call_ui(tm_merge(picks = make_test_picks()))
    page <- rvest::read_html(as.character(ui))
    expect_length(rvest::html_elements(page, "#test-join_keys"), 1L)
  })

  it("includes the mapped output element", {
    ui <- call_ui(tm_merge(picks = make_test_picks()))
    page <- rvest::read_html(as.character(ui))
    expect_length(rvest::html_elements(page, "#test-mapped"), 1L)
  })

  it("includes the src output element", {
    ui <- call_ui(tm_merge(picks = make_test_picks()))
    page <- rvest::read_html(as.character(ui))
    expect_length(rvest::html_elements(page, "#test-src"), 1L)
  })

  it("includes the table_merged output element", {
    ui <- call_ui(tm_merge(picks = make_test_picks()))
    page <- rvest::read_html(as.character(ui))
    expect_length(
      rvest::html_elements(page, "#test-table_merged"), 1L
    )
  })
})
