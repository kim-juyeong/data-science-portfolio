# 패키지 불러오기 
library(dplyr)
library(readxl)

# 문제1 iris 데이터 분석

# 1-(1) iris 데이터 특성 확인
data(iris)
?iris

dim(iris)
str(iris)
summary(iris)

# 1-(2) iris를 RData로 저장
save(iris, file = "bighw1_iris_rda.rda")

# 1-(3) iris를 CSV로 저장
write.csv(iris, file = "bighw1_iris_csv.csv", row.names = FALSE)

# 1-(4) 데이터 프레임으로 만들기
iris_csv <- read.csv("bighw1_iris_csv.csv")

# 1-(5) 엑셀에서 시트 1, 2, 3 읽고 Species_g에 값 부여
iris_pre_1 <- read_excel("bighw1_iris_excel.xlsx", sheet = 1)
iris_pre_2 <- read_excel("bighw1_iris_excel.xlsx", sheet = 2)
iris_pre_3 <- read_excel("bighw1_iris_excel.xlsx", sheet = 3)

iris_pre_1 <- iris_pre_1 %>% mutate(Species_g = 1)
iris_pre_2 <- iris_pre_2 %>% mutate(Species_g = 2)
iris_pre_3 <- iris_pre_3 %>% mutate(Species_g = 3)

# 1-(6) iris_pre_Species  데이터 프레임 생성
iris_pre_Species <- data.frame(
  Species_g = c(1, 2, 3),
  Species   = c("setosa","versicolor","virginica")
)

# 1-(7) 세로 결합
iris_pre_123 <- bind_rows(iris_pre_1, iris_pre_2, iris_pre_3)

# 1-(8) 가로 결합 후 Species_g 제외
iris_pre <- left_join(iris_pre_123, iris_pre_Species, by = "Species_g") %>%
  select(-Species_g)


# 문제2 iris_pre 데이터의 변수들에 대한 기본적인 기술통계분석

# 2-(1) iris_pre 데이터 특성 확인
dim(iris_pre)
str(iris_pre)
summary(iris_pre)

# 범주형: Species
# 빈도표, 상대도수표
table(iris_pre$Species)
prop.table(table(iris_pre$Species))

# 연속형: Sepal.Length, Sepal.Width, Petal.Length, Petal.Width
# 빈도, 평균, 분산, 표준편차, 최대, 최소, 사분위수, 사분위범위
num_vars <- c("Sepal.Length", "Sepal.Width", "Petal.Length", "Petal.Width")

for(v in num_vars){
  result <- iris_pre %>%
    summarise(
      빈도 = n(),
      평균 = mean(.data[[v]], na.rm = TRUE),
      분산 = var(.data[[v]], na.rm = TRUE),
      표준편차 = sd(.data[[v]], na.rm = TRUE),
      최소값 = min(.data[[v]], na.rm = TRUE),
      최대값 = max(.data[[v]], na.rm = TRUE),
      사분위수 = list(quantile(.data[[v]], probs = c(0.25, 0.5, 0.75), na.rm = TRUE)),
      사분위범위 = IQR(.data[[v]], na.rm = TRUE)
    )
  
  print(result)
}

# 2-(2) iris_pre 빈도막대그래프, 히스토그램, 상자그림
# 빈도 막대그래프 (범주형 변수)
for(v in names(iris_pre)){
  if(is.factor(iris_pre[[v]]) | is.character(iris_pre[[v]])){
    barplot(table(iris_pre[[v]]),
            main = paste(v, "빈도 막대그래프"),
            xlab = v,
            ylab = "빈도수",
            col = "lightblue",
            border = "white")
  }
}

# 히스토그램 (연속형 변수) 
for(v in names(iris_pre)){
  if(is.numeric(iris_pre[[v]])){
    hist(iris_pre[[v]],
         main = paste(v, "히스토그램"),
         xlab = v,
         col = "skyblue",
         border = "white")
  }
}

# 상자그림 (연속형 변수)
for(v in c("Sepal.Length", "Sepal.Width", "Petal.Length", "Petal.Width")){
  boxplot(iris_pre[[v]],
          main = paste(v, "상자그림"),
          col = "lightgray",
          horizontal = TRUE)
}


# 2-(3) 
#결측 제거 후 Petal.Width 상단 이상치 1개를 최대값으로 대체하여 iris_f 데이터 생성
# iris_f 데이터에 (1), (2) 분석 다시 실행

# 결측치 제거
iris_pre <- na.omit(iris_pre)

# Petal.Width의 이상치(극단적으로 큰 값 1개)를 최대값으로 대체
Q1 <- quantile(iris_pre$Petal.Width, 0.25)
Q3 <- quantile(iris_pre$Petal.Width, 0.75)
IQR_value <- Q3 - Q1
upper_limit <- Q3 + 1.5 * IQR_value

# 이상치 대체
iris_pre$Petal.Width <- ifelse(iris_pre$Petal.Width > upper_limit,
                               max(iris_pre$Petal.Width[iris_pre$Petal.Width <= upper_limit]),
                               iris_pre$Petal.Width)

# 이상치 대체 후 새로운 데이터프레임 생성
iris_f <- iris_pre

# 이상치 처리 후 확인
print(summary(iris_f$Petal.Width))

boxplot(iris_f$Petal.Width, main = "이상치 대체 후 Petal.Width Boxplot")

# iris_f 데이터 특성 확인
dim(iris_f)
str(iris_f)
summary(iris_f)

# 범주형: Species
table(iris_f$Species)
prop.table(table(iris_f$Species))

# 연속형: Sepal.Length, Sepal.Width, Petal.Length, Petal.Width
num_vars <- c("Sepal.Length", "Sepal.Width", "Petal.Length", "Petal.Width")
for(v in num_vars){
  x <- iris_f[[v]]
  
  # 1. 빈도표
  print(table(x))
  
  # 2. 평균
  print(mean(x, na.rm = TRUE))
  
  # 3. 분산
  print(var(x, na.rm = TRUE))
  
  # 4. 표준편차
  print(sd(x, na.rm = TRUE))
  
  # 5. 최소값
  print(min(x, na.rm = TRUE))
  
  # 6. 최대값
  print(max(x, na.rm = TRUE))
  
  # 7. 사분위수
  print(quantile(x, probs = c(0.25, 0.5, 0.75), na.rm = TRUE))
  
  # 8. 사분위범위
  print(IQR(x, na.rm = TRUE))
}


# 빈도 막대그래프 (범주형 변수)
for(v in names(iris_f)){
  if(is.factor(iris_f[[v]]) | is.character(iris_f[[v]])){
    barplot(table(iris_f[[v]]),
            main = paste(v, "빈도 막대그래프"),
            xlab = v,
            ylab = "빈도수",
            col = "lightblue",
            border = "white")
  }
}

# 히스토그램 (연속형 변수) 
for(v in names(iris_f)){
  if(is.numeric(iris_f[[v]])){
    hist(iris_f[[v]],
         main = paste(v, "히스토그램"),
         xlab = v,
         col = "skyblue",
         border = "white")
  }
}

# 상자그림 (연속형 변수)
for(v in c("Sepal.Length", "Sepal.Width", "Petal.Length", "Petal.Width")){
  boxplot(iris_f[[v]],
          main = paste(v, "상자그림"),
          col = "lightgray",
          horizontal = TRUE)
}


# 문제3 다양한 관점으로 iris_f 데이터 탐색

# 3-(1) Species 그룹별 Sepal/Petal 길이·폭의 평균/최대/최소
iris_f %>%
  group_by(Species) %>%
  summarise(
    Sepal.Length_mean = mean(Sepal.Length, na.rm=TRUE),
    Sepal.Length_max  = max(Sepal.Length,  na.rm=TRUE),
    Sepal.Length_min  = min(Sepal.Length,  na.rm=TRUE),
    Sepal.Width_mean  = mean(Sepal.Width,  na.rm=TRUE),
    Sepal.Width_max   = max(Sepal.Width,   na.rm=TRUE),
    Sepal.Width_min   = min(Sepal.Width,   na.rm=TRUE),
    Petal.Length_mean = mean(Petal.Length, na.rm=TRUE),
    Petal.Length_max  = max(Petal.Length,  na.rm=TRUE),
    Petal.Length_min  = min(Petal.Length,  na.rm=TRUE),
    Petal.Width_mean  = mean(Petal.Width,  na.rm=TRUE),
    Petal.Width_max   = max(Petal.Width,   na.rm=TRUE),
    Petal.Width_min   = min(Petal.Width,   na.rm=TRUE)
  )

# 3-(2) Petal 길이/폭을 0.5 / 0.2 간격으로 범주화 -> pl_g, pw_g
iris_f <- iris_f %>%
  mutate(
    pl_g = cut(Petal.Length, breaks = seq(0, max(Petal.Length), by = 0.5)),
    pw_g = cut(Petal.Width,  breaks = seq(0, max(Petal.Width),  by = 0.2))
  )

# 교차빈도표
table(iris_f$Species, iris_f$pl_g)
table(iris_f$Species, iris_f$pw_g)

# 3-(3) Species 구분 경계 설정하여 3개의 범주를 가지도록 -> pl_g_f, pw_g_f 생성
iris_f <- iris_f %>%
  mutate(
    # Petal.Length 기준: 2.5, 4.8
    pl_g_f = cut(Petal.Length,
                 breaks = c(0, 2.5, 4.8, max(Petal.Length)),
                 labels = c("short", "medium", "long"),
                 right = TRUE),
    
    # Petal.Width 기준: 0.8, 1.7
    pw_g_f = cut(Petal.Width,
                 breaks = c(0, 0.8, 1.7, max(Petal.Width)),
                 labels = c("thin", "normal", "thick"),
                 right = TRUE)
  )

# 교차빈도표 출력
table(iris_f$Species, iris_f$pl_g_f)
table(iris_f$Species, iris_f$pw_g_f)