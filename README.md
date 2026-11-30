# krrpkg

Gaussian kernel을 이용한 kernel ridge regression (KRR) R 패키지입니다.

## 설치

```r
remotes::install_github("20230852/krrpkg")
```

## 사용 예시

```r
library(krrpkg)

# 데이터 시뮬레이션
set.seed(1)
n <- 150
X <- matrix(runif(n, -1, 1), ncol = 1)
f <- function(x) sin(2 * pi * x) + 0.5 * cos(8 * pi * x)
y <- f(X[, 1]) + rnorm(n, sd = 0.1)

# 적합
fit <- krr_fit(X, y, rho = 20, lambda = 1e-3)

# 예측
xg <- matrix(seq(-1, 1, length.out = 400), ncol = 1)
yhat <- predict(fit, xg)

# 그림
plot(X[, 1], y, pch = 16, col = "grey60", xlab = "x", ylab = "y")
lines(xg[, 1], f(xg[, 1]), lwd = 2)
lines(xg[, 1], yhat, col = "red", lwd = 2)
```
