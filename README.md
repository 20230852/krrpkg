# krrpkg

Gaussian kernel을 이용한 kernel ridge regression (KRR) R 패키지입니다.

## 설치

```r
remotes::install_github("20230852/krrpkg")
```

## 사용 예시

시뮬레이션 데이터로 KRR을 적합하고 예측하는 과정입니다.

### 1. 데이터 생성
y = f(x) + 잡음 형태의 1차원 회귀 데이터를 만듭니다.

```r
library(krrpkg)

set.seed(1)
n <- 150
X <- matrix(runif(n, -1, 1), ncol = 1)
f <- function(x) sin(2 * pi * x) + 0.5 * cos(8 * pi * x)
y <- f(X[, 1]) + rnorm(n, sd = 0.1)
```

### 2. 적합
`krr_fit()`은 Gaussian kernel 행렬 K를 계산하고 α̂ = (K + λI)⁻¹y를 구합니다.

```r
fit <- krr_fit(X, y, rho = 20, lambda = 1e-3)
```

### 3. 예측
`predict()`는 새 데이터 x*에 대해 f̂(x*) = Σ α̂ᵢ exp(-ρ‖x* - xᵢ‖²)를 계산합니다.

```r
xg <- matrix(seq(-1, 1, length.out = 400), ncol = 1)
yhat <- predict(fit, xg)
```

### 4. 결과 확인
검은 선은 참 함수, 빨간 선은 KRR 예측입니다. 두 선이 거의 일치합니다.

```r
plot(X[, 1], y, pch = 16, col = "grey60", xlab = "x", ylab = "y")
lines(xg[, 1], f(xg[, 1]), lwd = 2)
lines(xg[, 1], yhat, col = "red", lwd = 2)
```
