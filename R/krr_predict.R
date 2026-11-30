#' Predict from a kernel ridge regression fit
#'
#' @description S3 method for predict() on "krr_fit" objects. For new data
#'   it returns the KRR prediction: the kernel matrix between the new data
#'   and the training data, multiplied by the estimated coefficient vector alpha_hat.
#' @param object A "krr_fit" object from krr_fit().
#' @param newdata m x p numeric matrix (or vector) of new predictors.
#'   If missing, fitted values at the training data are returned.
#' @param ... Unused.
#' @return A numeric vector of length m with the predicted values.
#' @rdname predict
#' @method predict krr_fit
#' @export
predict.krr_fit <- function(object, newdata, ...) {
  if (missing(newdata) || is.null(newdata)) return(object$fitted)
  newdata <- as.matrix(newdata)
  Kstar <- gaussian_kernel(newdata, object$X, object$rho)
  as.numeric(Kstar %*% object$alpha)
}
