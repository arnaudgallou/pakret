new_setting <- function(x, value, desc, type = typeof(value)) {
  structure(value, desc = desc, class = x, type = type)
}

.__settings__ <- list(
  bib = new_setting(
    "bib",
    value = 1L,
    desc = "Name or index of the `.bib` file to save references to.",
    type = "character|numeric"
  ),
  pkg = new_setting(
    "template",
    value = "the ':pkg' package version :ver [:ref]",
    desc = "Template used to cite a package."
  ),
  pkg_list = new_setting(
    "template",
    value = "':pkg' v. :ver [:ref]",
    desc = "Template used in `pkrt_list()`."
  ),
  r = new_setting(
    "template",
    value = "R version :ver [:ref]",
    desc = "Template used to cite R."
  ),
  sep = new_setting(
    "str",
    value = ", ",
    desc = "Separator used between packages in inline chunks."
  ),
  sep_last = new_setting(
    "str",
    value = ", and ",
    desc = "Separator used between the last two packages in inline chunks."
  )
)

.__pakret__ <- new.env(parent = emptyenv())

set <- function(..., .add = FALSE) {
  items <- eval(substitute(alist(...)))
  for (key in names(items)) {
    .__pakret__[[key]] <- eval_set(items, key, .add)
  }
}

eval_set <- function(x, key, add, envir = parent.frame(2L)) {
  x <- eval(x[[key]], envir = envir)
  if (is_string(x) && has_placeholder(x)) {
    x <- list(str = as_sprintf(x), vars = vars(x))
  }
  if (add) {
    x <- c(get(key), x)
  }
  x
}

get <- function(x) {
  .__pakret__[[x]]
}
