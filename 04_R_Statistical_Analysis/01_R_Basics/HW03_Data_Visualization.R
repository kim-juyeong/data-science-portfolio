#실행5_4 
library(ggplot2)  # ggplot2 패키지 설치 및 로드
mpg <- as.data.frame(ggplot2::mpg)  # 분석 데이터 준비

# 범주형 변수의 막대그래프
ggplot(data = mpg, aes(x = drv)) + geom_bar()

# 범주형 변수의 막대그래프 – 막대컬러설정
ggplot(data = mpg, aes(x = drv)) + geom_bar(fill=c("purple","grey","yellow"))
ggplot(data = mpg, aes(x = drv)) + geom_bar(fill=c("skyblue","darkblue","navy"))

# 범주형 변수의 막대그래프 – 제목삽입
ggplot(data = mpg, aes(x = drv)) + geom_bar(fill=c("skyblue","blue","navy"))+ 
  labs(title="drv 빈도")  
ggplot(data = mpg, aes(x = drv)) + geom_bar(fill=c("skyblue","blue","navy"))+ 
  labs(title="drv 빈도")  + theme(plot.title = element_text(hjust = 0.5, size = 15))

# 범주형 변수의 막대그래프 – 범주형 변수 2개
ggplot(data = mpg, aes(x = drv, fill = fl)) + geom_bar(position="dodge")


#실행5_5 
# 연속형 변수의 히스토그램
ggplot(data = mpg, aes(x = hwy)) + geom_histogram()

# 연속형 변수의 상자그림
ggplot(data = mpg, aes(y = hwy)) + geom_boxplot()

# 범주형 변수의 범주(집단)별 상자그림
ggplot(data = mpg, aes(x = drv, y = hwy)) + geom_boxplot()


#실행5_6 
# geom_col() 평균 막대 그래프 만들기 
# 1. 집단별 평균표 만들기
library(dplyr)
df_mpg <- mpg %>%
  group_by(drv) %>%
  summarise(mean_hwy = mean(hwy))
df_mpg

# 2. 그래프 생성하기
# 각 집단의 평균값을 막대 길이로 표현한 그래프
ggplot(data = df_mpg, aes(x = drv, y = mean_hwy)) + geom_col() 

# 3. 크기 순으로 정렬하기
ggplot(data = df_mpg, aes(x = reorder(drv, -mean_hwy), y = mean_hwy)) + 
  geom_col()


#연습5_2
#5-2-1
ggplot(data = mpg, aes(x = class)) + geom_bar()

#5-2-2
class_mpg <- mpg %>% 
  filter(class %in% c("compact", "subcompact", "suv"))
ggplot(data = class_mpg, aes(x = class, y = cty)) + geom_boxplot()

#5-2-3
#평균 표 생성
df <- mpg %>%
  filter(class == "suv") %>% 
  group_by(manufacturer) %>%
  summarise(mean_cty = mean(cty)) %>% 
  arrange(desc(mean_cty)) %>% 
  head(5)
#그래프 생성
ggplot(data =df, aes(x = reorder(manufacturer, -mean_cty), 
                     y = mean_cty)) + geom_col()


#실행5_7 
# 2개의 연속형 변수 간의 관계를 확인하기 위한 산점도
ggplot(data = mpg, aes(x = displ, y = hwy)) + geom_point()
# 범주형 변수의 범주(집단)별 컬러구분 추가 
ggplot(data = mpg, aes(x = displ, y = hwy, colour = class)) + geom_point()
# 축표시범위 세부설정 추가 
ggplot(data= mpg, aes(x= displ, y= hwy)) + geom_point() + xlim(3, 6) + ylim(10, 30) 


#실행5_8 
?economics
economics <- as.data.frame(ggplot2::economics)  # 분석 데이터 준비
ggplot(data = economics, aes(x = date, y = unemploy)) + geom_line()


#연습5_3
#5-3-1
ggplot(data = economics, aes(x = unemploy, y = psavert)) + geom_point()

#5-3-2
ggplot(data = economics, aes(x = date, y =  pce)) + geom_line()




#실행6_1 
# 데이터 준비
exam <- read.csv("chap3_csv_data.csv")

# 데이터 파악하기
str(exam) # 데이터 속성 확인

#분석준비
#정규성검정 (H0:모집단의 분포가 정규분포이다 vs H1:모집단 분포가 정규분포가 아니다)
shapiro.test(exam$math)
mean(exam$math)

# One Sample t-test
t.test(exam$math, mu = 60, alternative = "two.sided")


#실행6_2 
#분석준비 
table(exam$class)
exam_2samt <- exam %>% mutate(class_g = ifelse(class %in% c(1, 2, 3), "A", "B"))
exam_2samt

exam_2samt %>% 
  group_by(class_g) %>% 
  summarise(mean_math = mean(math))

#분산의 동질성 검정을 위한 Levene's test 패키지설치 및 로드
install.packages("lawstat")
library(lawstat)

#levene의 등분산검정(H0:두 집단의 분산이 같다 vs H1:두 집단은 분산이 다르다)
levene.test(exam_2samt$math, exam_2samt$class_g, location="mean")

# Two Sample t-test
t.test(data = exam_2samt, math ~ class_g, var.equal = T)


#실행6_3 math와 english 차이에 대한 대응표본 t검정

# Paired t-test
t.test(exam$math, exam$english, paired = T)


#연습6_1
#6-1-1
mpg <- as.data.frame(ggplot2::mpg)
str(mpg) 
table(mpg$class)
#One Sample t-test
t.test(mpg$cty, mu = 20, alternative = "two.sided")

#6-1-2
#분석준비
mpg_diff<- mpg %>% 
  select(class, cty) %>% 
  filter(class %in% c("compact", "suv"))
table(mpg_diff$class)

#levene의 등분산검정(H0:두 집단의 분산이 동질)
levene.test(mpg_diff$cty, mpg_diff$class, location="mean")

# Two Sample t-test
t.test(data = mpg_diff, cty ~ class, var.equal = T)

#6-1-3
# Paired t-test
t.test(mpg$cty, mpg$hwy, paired = T)


#실행6_4
# 등분산 검정
library(lawstat)
levene.test(exam$math, exam$class, location="mean")

# 1-way ANOVA
# oneway.test 사용, var.equal=T 설정하지 않으면 이분산 ANOVA 결과 나옴
oneway.test(data =exam, math ~class, var.equal=T)

exam %>%  group_by(class) %>% summarise(mean_math = mean(math))

#연습6_2
#6-2-1
levene.test(mpg$hwy, mpg$drv, location="mean")

oneway.test(data =mpg, hwy ~drv, var.equal=T)

mpg %>% group_by(drv) %>% summarise(mean_hwy = mean(hwy))


#실행6_5
#데이터 준비
exam_c <- exam %>%
  mutate(math_g = ifelse(math>=80, "A",ifelse(math>=60, "B", "C")),
         english_g = ifelse(english>=70, "A", "B"))
table(exam_c$math_g, exam_c$english_g)
#Chi square test of independence
chisq.test(table(exam_c$math_g, exam_c$english_g))


#실행6_6
#데이터 준비
c_table = data.frame(A=c(27, 77, 17), B=c(7, 53, 20), row.names=c("20", "30", "40"))
c_table

#Chi square test of independence
chisq.test(c_table)


#연습6_3
#6-3-1
#데이터 준비
c_table = data.frame(o=c(93, 55), c=c(72, 79), x=c(21, 30), 
                     row.names=c("m", "f"))
#Chi square test of independence
c_table
chisq.test(c_table)

#6-3-2
#데이터 준비
mpg <- as.data.frame(ggplot2::mpg)
mpg_chi2 <- mpg %>% 
  mutate(cty_g = ifelse(cty >= 20, "A", 
                        ifelse(cty >= 15, "B", "C")))
table(mpg_chi2$cty_g, mpg_chi2$drv)

#Chi square test of independence
chisq.test(table(mpg_chi2$cty_g, mpg_chi2$drv))


#실행6_7
#데이터 준비
exam <- read.csv("chap3_csv_data.csv") 
# 산점도 확인하기
ggplot(data = exam, aes(x = math, y = english)) + geom_point()

# 상관계수와 상관분석 
cor.test(exam$math, exam$english)


#연습6_4
#6-4-1
# 산점도 확인하기
ggplot(data = mpg, aes(x = cty, y = hwy)) + geom_point()

# 상관계수와 상관분석 
cor.test(mpg$cty, mpg$hwy)