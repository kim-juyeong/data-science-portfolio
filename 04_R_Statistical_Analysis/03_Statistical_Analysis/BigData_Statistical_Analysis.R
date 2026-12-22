# 대과제2

# 필요한 패키지 로드
library(readxl)   
library(ggplot2)  
library(dplyr) 
library(lawstat)

### 1 분석데이터 준비--------------------------------

# 1) 엑셀 데이터 읽기
df1 <- read_excel("bighw2_bigdata.xlsx")
df1 <- as.data.frame(df1)

# 2) 범주형 변수로 특성 변경
cat_vars <- c("c1", "c2", "c3", "c4", "c5",
              "c12", "c13", "c14", "c15", "c16",
              "c17", "c18", "c19", "c20", "c21", "c22")

for(v in cat_vars){
  df1[[v]] <- as.factor(df1[[v]])
}



### 2 기술통계---------------------------------------

# 1) 변수 특성 확인
str(df1)

# 2) 요약 통계량 확인
summary(df1)

# 3) ggplot으로 모든 범주형 변수 막대그래프 확인
cat_vars_all <- names(df1)[sapply(df1, is.factor)]
for(v in cat_vars_all){
  print(
    ggplot(df1, aes_string(x = v)) +
      geom_bar() +
      labs(title = paste("Barplot of", v))
  )
}

# 4) ggplot으로 모든 연속형 변수 히스토그램
num_vars_all <- names(df1)[sapply(df1, is.numeric)]
for(v in num_vars_all){
  print(
    ggplot(df1, aes_string(x = v)) +
      geom_histogram(bins = 30) +
      labs(title = paste("Histogram of", v))
  )
}



### 3 일표본t검정---------------------------------------

# 귀무가설(H0): 방과후학교에 참여하는 서울지역 일반고 학생들의
#               주당 방과후학교 참여시간(c6)의 평균은 3시간이다.
# 대립가설(H1): 방과후학교에 참여하는 서울지역 일반고 학생들의
#               주당 방과후학교 참여시간(c6)의 평균은 3시간이 아니다.

# 1) 방과후학교 '참여' 학생만 추출 (c6 > 0인 학생)
df_part <- df1 %>% filter(c6 > 0)

# 2) # 표본 수 확인
length(df_part$c6)
# 표본 수가 매우 크므로 중심극한정리에 따라 정규성을 가정하고 t검정을 수행함

# 3) 표본 평균 확인
mean(df_part$c6)
# 방과후학교 참여 학생(df_part)의 주당 평균 참여시간은 약 5.23시간이다.

# 4) 일표본 t검정
t.test(df_part$c6,
       mu = 3,
       alternative = "two.sided")
# 일표본 t검정 결과:
# t = 85.41, df = 18968, p-value < 2.2e-16
# p-value가 0.05보다 작으므로 귀무가설을 기각한다.
# 따라서 방과후학교 참여시간의 평균은 3시간과 통계적으로 유의한 차이가 있다.



### 4 독립표본t검정--------------------------------------

# 귀무가설(H0): c5 값이 1인 학생과 2인 학생의
#               c11 평균은 같다.
# 대립가설(H1): c5 값이 1인 학생과 2인 학생의
#               c11 평균은 다르다.

# 1) 등분산 검정 (Levene’s test)
levene.test(df1$c11, df1$c5, location = "mean")
# Levene 등분산 검정 결과:
# F = 286.10, p-value = 6.36e-64
# p-value가 0.05보다 작으므로 두 집단 간 분산은 다르다고 판단한다.
# 따라서 Welch의 t검정을 적용한다.

# 2) 독립표본 t검정 
t.test(c11 ~ c5,
       data     = df1,
       var.equal = FALSE)
# 독립표본 t검정 결과:
# t = -13.95, df = 30136.71, p-value = 4.40e-44
# p-value가 0.05보다 작으므로 귀무가설을 기각한다.
# 따라서 c5가 1인 학생과 2인 학생의 c11 평균은 통계적으로 유의한 차이가 있다.


### 5 일원배치분산분석------------------------------------

# 귀무가설(H0): c1 집단 간에 c11 평균은 차이가 없다.
# 대립가설(H1): c1 집단 중 적어도 하나는 c11 평균이 다르다.

# 1) 등분산 검정
levene.test(df1$c11, df1$c1, location = "mean")
# Levene 등분산 검정 결과:
# F = 1132.16, p-value < 2.2e-16
# p-value가 0.05보다 작으므로 등분산 가정은 만족하지 않는다.
# 따라서 Welch의 일원배치 분산분석을 적용한다.

# 2) 일원배치 분산분석 (Welch ANOVA)
oneway.test(c11 ~ c1,
            data      = df1,
            var.equal = FALSE)

# 일원배치 분산분석 결과:
# F = 1159.57, p-value < 2.2e-16
# p-value가 0.05보다 작으므로 귀무가설을 기각한다.
# 따라서 c1 집단 간 c11 평균에는 통계적으로 유의한 차이가 존재한다.


### 6 상관분석--------------------------------------------

# 귀무가설(H0): 연속형 변수 c6와 c11 사이의 모상관계수(ρ)는 0이다.
# 대립가설(H1): 연속형 변수 c6와 c11 사이의 모상관계수(ρ)는 0이 아니다.

# 1) 상관분석 (피어슨 상관)
cor.test(df1$c6,
         df1$c11,
         use    = "complete.obs",
         method = "pearson")
# 상관분석 결과:
# 상관계수 r = -0.0798
# p-value = 6.55e-50
# p-value가 0.05보다 작으므로 귀무가설을 기각한다.
# 따라서 c6와 c11 사이에는 통계적으로 유의한 음의 상관관계가 존재한다.



### 7 독립성 검정-----------------------------------------

# 귀무가설(H0): 범주형 변수 c1과 c5는 서로 독립이다.
# 대립가설(H1): 범주형 변수 c1과 c5는 서로 연관이 있다.

# 1) 교차표 생성
tbl_c1_c5 <- table(df1$c1, df1$c5)

# 2) 독립성 검정 (카이제곱 검정)
chisq.test(tbl_c1_c5)
# 카이제곱 독립성 검정 결과:
# χ² = 1545.02, df = 3, p-value < 2.2e-16
# p-value가 0.05보다 작으므로 귀무가설을 기각한다.
# 따라서 c1과 c5는 서로 독립이 아니며 통계적으로 유의한 연관성이 있다.

