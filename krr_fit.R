#' Gaussian kernel matrix
#'
#' @description Computes K_ij = exp(-rho * ||x_i - z_j||^2).
#' @param X n x p numeric matrix.
#' @param Z m x p numeric matrix. Defaults to X.
#' @param rho Positive scalar, kernel parameter.
#' @return An n x m numeric matrix.
#' @export
gaussian_kernel <- function(X, Z = X, rho = 1) {
  X <- as.matrix(X); Z <- as.matrix(Z)
  D2 <- outer(rowSums(X^2), rowSums(Z^2), "+") - 2 * tcrossprod(X, Z)
  D2[D2 < 0] <- 0
  exp(-rho * D2)
}

#' Fit kernel ridge regression
#'
#' @description Fits KRR with the Gaussian kernel and returns
#'   alpha_hat = (K + lambda I)^{-1} y.
#' @param X n x p numeric matrix (or vector) of predictors.
#' @param y Numeric response vector of length n.
#' @param rho Positive scalar, Gaussian kernel parameter.
#' @param lambda Positive scalar, ridge penalty.
#' @return An object of class "krr_fit": a list with alpha, X, rho, lambda, fitted.
#' @rdname fit
#' @export
krr_fit <- function(X, y, rho = 1, lambda = 1e-2) {
  X <- as.matrix(X)
  n <- nrow(X)
  K <- gaussian_kernel(X, X, rho)
  alpha <- as.numeric(solve(K + lambda * diag(n), y))
  structure(list(alpha = alpha, X = X, rho = rho, lambda = lambda,
                 fitted = as.numeric(K %*% alpha)),
            class = "krr_fit")
}
