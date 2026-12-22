#실행3_8
library(dplyr)  # dplyr 패키지 준비

# 학생 1~5번 시험 데이터 생성
group_a <- data.frame(id = c(1, 2, 3, 4, 5),
                      test = c(60, 80, 70, 90, 85))
# 학생 6~10번 시험 데이터 생성
group_b <- data.frame(id = c(6, 7, 8, 9, 10),
                      test = c(70, 83, 65, 95, 80))
# 세로로 합치기
group_all <- bind_rows(group_a, group_b)  # 데이터 합쳐서 group_all에 할당
group_all  


#연습3_6
#3-6-1
mpg_add <- read.csv("chap3_ex6_data.csv")

#3-6-2
mpg_final <- bind_rows(mpg, mpg_add)


#실행3_9
# library(dplyr)  # dplyr 패키지 준비

# 중간고사 데이터 생성
test1 <- data.frame(id = c(1, 2, 3, 4, 6),
                    class = c(1, 2, 3, 1, 2),
                    midterm = c(60, 80, 70, 90, 85))
# 기말고사 데이터 생성
test2 <- data.frame(id = c(1, 2, 3, 4, 5),
                    final = c(70, 83, 65, 95, 80))
# 교사명단 데이터 생성
name <- data.frame(class = c(1, 2, 3),
                   teacher = c("kim", "lee", "park"))

# id 기준으로 가로로 합치기
exam <- left_join(test1, test2, by = "id")  # id 기준으로 합쳐 exam에 할당
exam

# class 기준으로 가로로 합치기
exam_new <- left_join(exam, name, by = "class")
exam_new

exam_right <- right_join(test1, test2, by = "id")
exam_right

exam_inner <- inner_join(test1, test2, by = "id")
exam_inner

exam_full <- full_join(test1, test2, by = "id")
exam_full


#연습3_7
#3-7-1
fuel <- data.frame(fl = c("c", "d", "e", "p", "r"),
                   price_fl = c(2.35, 2.38, 2.11, 2.76, 2.22))
fuel

#3-7-2
mpg <- as.data.frame(ggplot2::mpg)   #mpg 데이터 불러오기

mpg <- left_join(mpg, fuel, by = "fl")   #mpg에 연료 가격 변수 추가

mpg_fl <- mpg %>% select(model, fl, price_fl)  #model, f1, price_f1 추출
head(mpg_fl, 5)


#실행3_10
#결측치 만들기/ 확인하기
df <- data.frame(sex = c("M", "F", NA, "M", "F"),
                 score = c(5, 4, 3, 4, NA))
df
is.na(df)         # 결측치 확인
table(is.na(df))  # 결측치 빈도 출력

table(is.na(df$sex))    # sex 결측치 빈도 출력
table(is.na(df$score))  # score 결측치 빈도 출력

mean(df$score)  # 평균
sum(df$score)   # 합계

# 데이터에서 결측 제거하기
# library(dplyr) # dplyr 패키지 로드

# score 결측치 제외
df %>% filter(is.na(score))   # score가 NA인 데이터만 출력
df %>% filter(!is.na(score))  # score 결측치 제거

df_nomiss <- df %>% filter(!is.na(score))  # 데이터에서 score 결측치 제거
mean(df_nomiss$score)                      # score 평균 산출
sum(df_nomiss$score)                       # score 합계 산출

# 결측치가 하나라도 있으면 제거하기
# score, sex 결측치 없는 데이터 추출
df_nomiss <- df %>% filter(!is.na(score) & !is.na(sex))
df_nomiss 

# 모든 변수에 결측치 없는 데이터 추출
df_nomiss2 <- na.omit(df) 
df_nomiss2    

# 함수의 결측치 제외 기능 이용하기 - na.rm = T
mean(df$score, na.rm = T)  # 결측치 제외하고 평균 산출
sum(df$score, na.rm = T)   # 결측치 제외하고 합계 산출


#실행3_11
# 결측을 제외한 평균 확인
mean(df$score, na.rm = T)  # 결측치 제외하고 평균 산출

# 평균으로 대체하기
df$score <- ifelse(is.na(df$score), 4, df$score)  # score가 NA면 4로 대체
table(is.na(df$score)) 


#연습3_8
mpg <- as.data.frame(ggplot2::mpg)           # mpg 데이터 불러오기
mpg[c(65, 124, 131, 153, 212), "hwy"] <- NA  # NA 할당하기

#3-8-1
table(is.na(mpg$drv))#drv 결측치 빈도표 출력
table(is.na(mpg$hwy))#hwy 결측치 빈도표 출력

#3-8-2
mpg_drv_4 <- mpg %>% filter(!is.na(hwy) &drv=="4")    #결측치 제외
mpg_drv_f <- mpg %>% filter(!is.na(hwy) &drv=="f")
mpg_drv_r <- mpg %>% filter(!is.na(hwy) &drv=="r")

mean(mpg_drv_4$hwy, na.rm = T)   #평균 구해보기
mean(mpg_drv_f$hwy)
mean(mpg_drv_r$hwy)


#실행3_12
#성별 m,f 몸무게 kg단위 값, 만족도 점수 1,2,3,4,5 가지는 데이터 생성
outlier <- data.frame(sex = c("m", "f", "f", "x", "f", "m"),
                      weight = c(50, 65, 48, 298, 45, 77),
                      score = c(5, 4, 3, 4, 2, 6))
outlier

#이상치 확인하기
table(outlier$sex)
table(outlier$weight)
table(outlier$score)

# 이상치를 결측으로 처리하기
outlier$sex <- ifelse(outlier$sex == "x", NA, outlier$sex)    # sex가 3이면 NA 할당
outlier

# weight가 200이상 이면 NA 할당
outlier$weight <- ifelse(outlier$weight > 200, NA, outlier$weight)
outlier

# score가 1~5 아니면 NA 할당
outlier$score <- ifelse(outlier$score > 5, NA, outlier$score)
outlier

# 결측 제외하고 분석
outlier %>% filter(!is.na(sex) & !is.na(weight) & !is.na(score))


#연습3_9
#3-9-1
mpg <- as.data.frame(ggplot2::mpg)      #mpg 데이터 불러오기
mpg[c(10, 14, 58, 93), "drv"] <- "k"    #drv 이상치 할당
mpg[c(29, 43, 129, 203), "cty"] <- c(1, 2, 100, 200)  #cty 이상치 할당
#이상치 확인
table(mpg$drv)
table(mpg$cty)  #연속형 변수에 빈도표 출력은 적절하지 않습니다. 5장에서 배울 예정.

#drv가 4, f, r이면 기존 값 유지, 그 외 NA 할당
mpg$drv <- ifelse(mpg$drv %in% c("4", "f", "r"), mpg$drv, NA)
#cty가 5~40 벗어나면 NA 할당
mpg$cty <- ifelse(mpg$cty < 5 | mpg$cty > 40, NA, mpg$cty)

#이상치 확인
table(mpg$drv)
table(mpg$cty)  #연속형 변수에 빈도표 출력은 적절하지 않습니다. 5장에서 배울 예정.

mpg_out <- mpg %>%  filter(!is.na(drv) & !is.na(cty))   #결측치 제외

#3-9-2
mpg_out_4 <- mpg_out %>% filter(drv=="4")
mpg_out_f <- mpg_out %>% filter(drv=="f")
mpg_out_r <- mpg_out %>% filter(drv=="r")
mean(mpg_out_4$cty, na.rm = T) #평균 구해보기
mean(mpg_out_f$cty)
mean(mpg_out_r$cty)


#실행4_1
# frequency 분석 데이터 준비
exam_freq <- read.csv("chap2_csv_data.csv",fileEncoding = "euc-kr")  
summary(exam_freq)

# 빈도 통계량 확인하기
table(exam_freq$grade)
table(exam_freq$gender1)
table(exam_freq$mid)  # 연속형 변수의 빈도표는 거의 사용하지 않음

# 두 변수 조합 빈도 통계량 확인하기 (교차표)
# grade, gender 별 빈도표
table(exam_freq$grade, exam_freq$gender1)
# grade, gender 별 빈도의 비율
prop.table(table(exam_freq$grade, exam_freq$gender1))
# grade, gender 별 빈도의 비율을 퍼센트로
prop.table(table(exam_freq$grade, exam_freq$gender1))*100

# grade, gender 별 빈도표에 합계 추가
addmargins(table(exam_freq$grade, exam_freq$gender1))
addmargins(prop.table(table(exam_freq$grade, exam_freq$gender1)))
addmargins(prop.table(table(exam_freq$grade, exam_freq$gender1))*100)


#연습4_1
#4-1-1
mpg <- as.data.frame(ggplot2::mpg)

summary(mpg)
?mpg

table(mpg$manufacturer)
table(mpg$class)

#4-1-2
table(mpg$manufacturer, mpg$class)
addmargins(table(mpg$manufacturer, mpg$class))
addmargins(prop.table(table(mpg$manufacturer, mpg$class)))
addmargins(prop.table(table(mpg$manufacturer, mpg$class))*100)


#실행4_2 
# frequency 분석 데이터 준비
exam_freq <- read.csv("chap2_csv_data.csv",fileEncoding = "euc-kr")  
summary(exam_freq) 

table(exam_freq$mid)  # 연속형 변수의 빈도표는 거의 사용하지 않음

# 그룹화된 변수 파생하여 도수표 확인하기
#library(dplyr) # dplyr 패키지 준비

exam_freq <- exam_freq %>%
  mutate(mid_g = ifelse(mid >= 90, 90, ifelse(mid >= 80, 80, ifelse(mid >= 70, 70, 
                                                                    ifelse(mid >= 60, 60, ifelse(mid >= 50, 50, ifelse(mid >= 40, 40, ifelse(mid >= 30, 
                                                                                                                                             30, ifelse(mid >= 20, 20, ifelse(mid >= 10, 10, 0))))))))))
table(exam_freq$mid_g)  

# cut 함수 사용
breaks <-c(10,20,30,40,50,60,70,80,90,100)
exam_freq_g <- cut(exam_freq$mid, breaks, right=T)
table(exam_freq_g) 

hist(exam_freq$mid, breaks)


#연습4_2
#4-2-1
##library(dplyr)
mpg <- as.data.frame(ggplot2::mpg) #mpg 데이터 불러오기
summary(mpg) 
#계급 변수값을 문자형으로
mpg <- mpg %>%
  mutate(cty_g = ifelse(cty >= 45, "45", ifelse(cty >= 40, "40", 
                                                ifelse(cty >= 35, "35", ifelse(cty >= 30, "30", ifelse(cty >= 25, "25", 
                                                                                                       ifelse(cty >= 20, "20", ifelse(cty >= 15, "15", ifelse(cty >= 10, "10", "5")))))))))

mpg <- mpg %>%
  mutate(hwy_g = ifelse(hwy >= 45, "45", ifelse(hwy >= 40, "40", 
                                                ifelse(hwy >= 35, "35", ifelse(hwy >= 30, "30", ifelse(hwy >= 25, "25", 
                                                                                                       ifelse(hwy >= 20, "20", ifelse(hwy >= 15, "15", ifelse(hwy >= 10, "10", "5")))))))))

table(mpg$cty_g)   #숫자계급을 문자형으로 입력시 오름차순 정렬이 달라짐
table(mpg$hwy_g)

#계급 변수값을 숫자형으로
mpg <- mpg %>%
  mutate(cty_g = ifelse(cty >= 45, 45, ifelse(cty >= 40, 40, 
                                              ifelse(cty >= 35, 35, ifelse(cty >= 30, 30, ifelse(cty >= 25, 25, 
                                                                                                 ifelse(cty >= 20, 20, ifelse(cty >= 15, 15, ifelse(cty >= 10, 10, 5)))))))))

mpg <- mpg %>%
  mutate(hwy_g = ifelse(hwy >= 45, 45, ifelse(hwy >= 40, 40, 
                                              ifelse(hwy >= 35, 35, ifelse(hwy >= 30, 30, ifelse(hwy >= 25, 25, 
                                                                                                 ifelse(hwy >= 20, 20, ifelse(hwy >= 15, 15, ifelse(hwy >= 10, 10, 5)))))))))

#4-2-2
table(mpg$cty_g)  #도수분포표 확인
table(mpg$hwy_g)

table(mpg$cty_g, mpg$hwy_g)  #교차빈도표 확인


#실행4_3
exam <- read.csv("chap3_csv_data.csv") # 데이터 준비
summary(exam)

table(is.na(exam$math))
mean(exam$math) 
sd(exam$math) 
var(exam$math) 
sum(exam$math) 
min(exam$math) 
max(exam$math) 
median(exam$math) 
range(exam$math) 
diff(range(exam$math)) 
quantile(exam$math, 0.25)
quantile(exam$math, 0.5)
quantile(exam$math, 0.75)
IQR(exam$math) 

# dplyr 패키지로 데이터의 통계량을 다양한 관점으로 확인하기
#library(dplyr) # dplyr 패키지 로드

exam %>% summarise( n=n(),
                    n_math =length(math),
                    mean_math = mean(math),
                    sd_math = sd(math),
                    var_math = var(math),
                    sum_math = sum(math),
                    min_math = min(math),
                    max_math = max(math),
                    median_math = median(math),
                    range_math = diff(range(math)),
                    q1_math = quantile(math, 0.25),
                    q2_math = quantile(math, 0.5),
                    q3_math = quantile(math, 0.75),
                    IQR_math = IQR(math) 
)

# 그룹별로 기술통계량 확인하기
exam %>%
  group_by(class) %>% # class 별로 분리
  summarise( n=n(), 
             mean_math = mean(math),
             sd_math = sd(math),
             var_math = var(math),
             sum_math = sum(math),
             min_math = min(math),
             max_math = max(math),
             median_math = median(math),
             range_math = diff(range(math)),
             q1_math = quantile(math, 0.25),
             q2_math = quantile(math, 0.5),
             q3_math = quantile(math, 0.75),
             IQR_math = IQR(math) )

# 여러개의 그룹변수 사용하기
exam %>%
  mutate(eng_group = ifelse(english >= 90, "A", "B")) %>%  # 그룹변수 추가로 만들기
  group_by(class, eng_group) %>% 
  summarise( n=n(), 
             mean_math = mean(math),
             sd_math = sd(math),
             var_math = var(math)  )

# 평균이 높은 그룹 5개만 출력
exam %>%
  mutate(eng_group = ifelse(english >= 90, "A", "B")) %>%
  group_by(class, eng_group) %>% 
  summarise( n=n(), 
             mean_math = mean(math),
             sd_math = sd(math),
             var_math = var(math)  ) %>% 
  arrange(desc(mean_math))  %>%
  head(5) 

# class가 1인 경우만 출력
exam %>%
  mutate(eng_group = ifelse(english >= 90, "A", "B")) %>%
  group_by(class, eng_group) %>% 
  summarise( n=n(), 
             mean_math = mean(math),
             sd_math = sd(math),
             var_math = var(math)  ) %>% 
  arrange(desc(mean_math))  %>% 
  filter(class == 1)


#연습4_3
##library(dplyr)
mpg <- as.data.frame(ggplot2::mpg) #mpg 데이터 불러오기

#4-3-1
mpg %>% 
  group_by(class) %>% # class 별 분리
  summarise(mean_cty = mean(cty)) # cty 평균 구하기

#4-3-2
mpg %>% 
  group_by(class) %>% # class 별 분리
  summarise(mean_cty = mean(cty)) %>% # cty 평균 구하기
  arrange(desc(mean_cty)) # 내림차순 정렬하기

#4-3-3  
mpg %>% 
  group_by(manufacturer) %>% # manufacturer 별 분리
  summarise(mean_hwy = mean(hwy)) %>% # hwy 평균 구하기
  arrange(desc(mean_hwy)) %>% # 내림차순 정렬하기
  head(3) # 상위 3행 출력

#4-3-4
mpg %>% 
  filter(class == "compact") %>% # compact 추출
  group_by(manufacturer) %>% # manufacturer 별 분리
  summarise(count = n()) %>% # 빈도 구하기
  arrange(desc(count)) # 내림차순 정렬


#실행5_1 
# 분석 데이터 준비
mpg <- as.data.frame(ggplot2::mpg)

# 범주형 변수의 빈도막대그래프
table(mpg$manufacturer)
manufacturer_table  <- table(mpg$manufacturer )
table(mpg$trans)
trans_table <- table(mpg$trans)

barplot(manufacturer_table)
barplot(table(mpg$manufacturer))

barplot(trans_table)
barplot(table(mpg$trans))

# 막대 길이에 빈도 대신 비율 표시하기
manufacturer_proptable  <- prop.table(table(mpg$manufacturer ))
barplot(manufacturer_proptable)


#실행5_3  
# 연속형 변수의 막대그래프
# 분석 데이터 준비
mpg <- as.data.frame(ggplot2::mpg)

# 그룹화된 변수 파생하여 막대그래프 확인하기
library(dplyr) # dplyr 패키지 준비
mpg <- mpg %>% 
  mutate(cty_g = ifelse(cty >= 45, 45, ifelse(cty >= 40, 40, ifelse(cty >= 35, 35, 
                                                                    ifelse(cty >= 30, 30, ifelse(cty >= 25, 25,ifelse(cty >= 20, 20, ifelse(cty >= 15, 15,                                                                                                                                           ifelse(cty >= 10, 10, 5))))))))) 
table(mpg$cty_g)  
cty_g_table <- table(mpg$cty_g) 
barplot(cty_g_table)

# breaks 사용
breaks_10 <-c(0,10,20,30,40,50)
hist(mpg$cty, breaks_10)

breaks_5 <-c(0,5,10,15,20,25,30,35,40,45)
hist(mpg$cty, breaks_5)

hist(mpg$cty) # breaks 사용하지 않고 그리기
hist(mpg$cty, probability=T) # 상대도수로 그리기
hist(mpg$cty, breaks_5, probability=T)

# 연속형 변수의 줄기잎그림
stem(mpg$cty)
stem(mpg$cty, scale=2)
stem(mpg$cty, scale=4)

# 연속형 변수의 상자그림
boxplot(mpg$cty)
boxplot(mpg$cty, col="grey")
boxplot(mpg$cty, col="red", horizontal=T)
boxplot(mpg$cty, col="pink", horizontal=F)


#연습5_1
#5-1-1
mpg <- as.data.frame(ggplot2::mpg) #데이터 불러오기
#빈도막대그래프
fl_table <- table(mpg$fl)
barplot(fl_table) #화면의 세로길이가 짧게 설정된 경우 그래프가 표시되지 않을 수 있음
#막대 길이에 빈도 대신 비율 표시하기
fl_proptable <- prop.table(table(mpg$fl))
barplot(fl_proptable)

#5-1-2
#그룹화된 변수 파생하여 막대그래프 확인하기
library(dplyr)  #dplyr 패키지 준비
mpg <- mpg %>% 
  mutate(hwy_g = ifelse(hwy >= 45, 45, ifelse(hwy >= 40, 40, ifelse(hwy >= 35, 35,
                                                                    ifelse(hwy >= 30, 30, ifelse(hwy >= 25, 25, ifelse(hwy >= 20, 20, ifelse(hwy >= 15, 15, ifelse(hwy >= 10, 10, 5)))))))))

hwy_g_table <- table(mpg$hwy_g)
barplot(hwy_g_table)

hwy_g_proptable <- prop.table(table(mpg$hwy_g))
barplot(hwy_g_proptable)

#5-1-3
stem(mpg$hwy)
boxplot(mpg$hwy)