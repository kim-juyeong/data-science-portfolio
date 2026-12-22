#실행2_1
#변수만들기
a <- 1
a
b <- 2
b
c <- 3
c
d <- 3.5
d
a+b
a+b+c
4/b
5*b

# 여러 값으로 구성된 변수 만들기
# c()
var1 <- c(1, 2, 5, 7, 8) # 숫자 다섯 개로 구성된 var1 생성
var1
var2 <- c(1:5) # 1~5 까지 연속값으로 var2 생성
var2

# seq()
var3 <- seq(1, 5) # 1~5 까지 연속값으로 var3 생성
var3
var4 <- seq(1, 10, by = 2) # 1~10 까지 2 간격 연속값으로 var4 생성
var4
var5 <- seq(1, 10, by = 3) # 1~10 까지 3 간격 연속값으로 var5 생성
var5

# 숫자변수로 연산하기
var1
var1+2
var1
var2
var1+var2

#개수가 다른 변수들의 연산
var4
var5
var4+var5


#실행2_2
# 문자로 된 변수 만들기
str1 <- "a"
str1
str2 <- "text"
str2
str3 <- "Hello World!"
str3

# 연속 문자 변수 만들기
str4 <- c("a", "b", "c")
str4
str5 <- c("Hello!", "World", "is", "good!")
str5

# 문자 변수는 사칙연산 불가
str1+2


#실행2_3
# 숫자함수의 사용
x <- c(1, 2, 3)
mm<-mean(x)
max(x)
min(x)

# 문자함수의 사용
paste(str5, collapse = ",") # 쉼표를 구분자로 str4 의 단어들 하나로 합치기
paste(str5, collapse = " ")

# 함수를 이용한 새로운 변수 생성
x_mean <- mean(x)
x_mean
str5_paste <- paste(str5, collapse = " ")
str5_paste


#연습2_2
#2-2-1
score<-c(80, 60, 70, 50, 90)
score

#2-2-2
mean(score)

#2-2-3
mean_score<-mean(score)
mean_score


#실행2_4
# 데이터 프레임 만들기
english <- c(90, 80, 60, 70) # 영어 점수 변수 생성
english
math <- c(50, 60, 100, 20) # 수학 점수 변수 생성
math

# english, math 로 데이터 프레임 생성해서 df_midterm 에 할당
df_midterm <- data.frame(english, math)
df_midterm 
class <- c(1, 1, 2, 2)
class

# 같은 이름의 데이터프레임을 생성하면 기존의 것을 덮어씀
df_midterm <- data.frame(english, math, class)
df_midterm

mean(df_midterm$english) # df_midterm 의 english 로 평균 산출
mean(df_midterm$math) # df_midterm 의 math 로 평균 산술

# 데이터 프레임 한 번에 만들기
df_midterm_2 <- data.frame(english = c(90, 80, 60, 70),
                           math = c(50, 60, 100, 20),
                           class = c(1, 1, 2, 2))
df_midterm_2


#연습2_3
#2-3-1
df_sales <- data.frame(fruit = c("사과", "딸기", "수박"),
                       price = c(1800, 1500, 3000),
                       volume = c(24, 38, 13))
df_sales

#2-3-2
mean(df_sales$price) #가격 평균
mean(df_sales$volume) #판매량 평균


#실행 2_5
# 엑셀 파일 불러오기
# readxl 패키지 설치 및 로드
install.packages("readxl")
library(readxl)

# 엑셀파일 불러오기 (경로 지정 확인)
df_exam <- read_excel("D:/R_programming/chap2_excel_data.xlsx")
df_exam <- read_excel("chap2_excel_data.xlsx")
df_exam 
mean(df_exam$mid)
mean(df_exam$final)

# 엑셀 파일에 시트가 여러 개인 경우
df_exam_2 <- read_excel("chap2_excel_data.xlsx", sheet = 3)
df_exam_2

# 엑셀 파일 첫 번째 행이 변수명이 아닌경우
df_exam_3 <- read_excel("chap2_excel_data.xlsx", col_names = F, sheet = 2)
df_exam_3


#실행2_6
# csv 파일 불러오기
df_exam_csv <- read.csv("chap2_csv_data.csv", fileEncoding = "euc-kr")

# 한글data 오류 해결:read.csv("chap2_csv_data.csv",fileEncoding = "euc-kr")

# 데이터 프레임을 CSV 파일로 저장하기
df_midterm <- data.frame(english = c(90, 80, 60, 70),
                         math = c(50, 60, 100, 20),
                         class = c(1, 1, 2, 2))
write.csv(df_midterm, file = "df_midterm.csv")


#실행2_7 
# RData 파일 활용하기
# 데이터 프레임을 RData 파일로 저장하기 (프레임명까지 저장됨)
save(df_midterm, file = "test_df_midterm.rda")

# RData 불러오기 
load("test_df_midterm.rda")
df_midterm 


#연습2_4
#2-4-1
df_ex4_sheet1 <- read_excel("chap2_ex4_data.xlsx", sheet = 1)
df_ex4_sheet1
df_ex4_sheet2 <- read_excel("chap2_ex4_data.xlsx", sheet = 2)
df_ex4_sheet2

#2-4-2
write.csv(df_ex4_sheet1, file = "df_ex4_sheet1.csv")
save(df_ex4_sheet2, file = "df_ex4_sheet2.rda")







#실행3_2
# 데이터 준비
exam <- read.csv("chap3_csv_data.csv")

# 데이터 파악하기
head(exam, 10) # 앞에서부터 10 행까지 출력, 지정안하면 6행까지
tail(exam, 10) # 뒤에서부터 10 행까지 출력, 지정안하면 6행까지
View(exam) # 뷰어창 확인 **R프로그램은 명령어의 대소문자를 구분**
dim(exam) # 행, 열 출력
str(exam) # 데이터 속성 확인
summary(exam) # 요약통계량 출력


#연습3_1
head(mpg)

mpg <- as.data.frame(ggplot2::mpg) # 패키지 내장데이터를 프로젝트 데이터프레임으로 저장

head(mpg)
tail(mpg) 
View(mpg) 
dim(mpg) 
str(mpg)
summary(mpg) 


#실행3_3
# dplyr 패키지 설치와 로드
install.packages("dplyr") 
library(dplyr)

# 데이터 준비
exam <- read.csv("chap3_csv_data.csv")

# 단축키 [Ctrl+Shit+M]으로 %>% 기호 입력
# 조건에 해당되는 행 추출하기
exam %>% filter(class == 1) # exam 에서 class 가 2 인 경우만 추출하여 출력
exam %>% filter(class != 2) # 2 반이 아닌 경우

exam %>% filter(class == 1 | class == 3 | class == 5) # 1, 3, 5 반에 해당되면 추출
exam %>% filter(class %in% c(1,3,5)) # 1, 3, 5 반에 해당하면 추출, %in% 기호 이용

# 초과, 미만, 이상, 이하 조건 걸기
exam %>% filter(math > 50) # 수학 점수가 50 점을 초과한 경우
exam %>% filter(class == 1 & math >= 50) # 1 반이고 수학 점수가 50 점 이상인 경우
exam %>% filter(math >= 90 | english >= 90) 
# 수학 점수가 90 점 이상이거나 영어점수가 90 점 이상인 경우

# 추출한 행으로 데이터 만들기
class1 <- exam %>% filter(class == 1) # class 가 1 인 행 추출, class1 에 할당
class2 <- exam %>% filter(class == 2) # class 가 2 인 행 추출, class2 에 할당

mean(class1$math) # 1 반 수학 점수 평균 구하기
mean(class2$math) # 2 반 수학 점수 평균 구하기


#연습3_2
#3-2-1
mpg <- as.data.frame(ggplot2::mpg) # mpg 데이터 불러오기

mpg_a <- mpg %>% filter(displ <= 4) #displ 4 이하 추출
mpg_b <- mpg %>% filter(displ >= 5) #displ 5 이상 추출
mean(mpg_a$hwy) #displ 4 이하 hwy 평균
mean(mpg_b$hwy) #displ 5 이상 hwy 평균


#3-2-2
mpg_audi <- mpg %>% filter(manufacturer == "audi") # audi 추출
mpg_toyota <- mpg %>% filter(manufacturer == "toyota") # toyota 추출
mean(mpg_audi$cty) #audi의 cty 평균
mean(mpg_toyota$cty) #toyota의 cty 평균

#3-2-3
#manufacturer가 chevrolet, ford, honda에 해당하면 추출
mpg_new <- mpg %>% filter(manufacturer %in% c("chevrolet","ford", "honda"))
mean(mpg_new$hwy)

#실행3_4
library(dplyr) # dplyr 패키지 준비
exam <- read.csv("chap3_csv_data.csv") # 데이터 준비

# 필요한 변수만 추출하기
exam %>% select(math) # math 추출
exam %>% select(class, math, english) # class, math, english 변수 추출
exam %>% select(-math) # math 제외
exam %>% select(-math, -english) # math, english 제외

# dplyr 함수 조합하기
# class 가 1 인 행만 추출한 다음 english 추출
exam %>% filter(class == 1) %>% select(english)

# 기호 위치 확인하기
exam %>% filter(class == 1) %>% 
  select(english)
exam %>% filter(class == 1) %>% 
  select(english) # select 인식 못함, 에러


#연습3_3
#3-3-1
mpg <- as.data.frame(ggplot2::mpg) # mpg 데이터 불러오기

df <- mpg %>% select(class, cty) %>% # class, cty 변수 추출
  filter(class %in% c("suv", "compact"))
head(df) # df 일부 출력

#3-3-2
df_suv <- df %>% filter(class == "suv") # class가 suv인 행 추출
df_compact <- df %>% filter(class == "compact") # class가 compact인 행 추출
mean(df_suv$cty) # suv의 cty 평균
mean(df_compact$cty) # compact의 cty 평균


#실행3_5
# 순서대로 정렬하기
exam %>% arrange(math) # math 오름차순 정렬
exam %>% arrange(desc(math)) # math 내림차순 정렬

exam %>% arrange(class, math) # 여러개 변수를 정렬하기
exam %>% arrange(class, desc(math)) 


#연습3_4
#3-4-1
library(ggplot2)
mpg <- as.data.frame(ggplot2::mpg) #mpg 데이터 불러오기

mpg %>% arrange(manufacturer, class, cty)

#3-4-2
mpg %>% select(manufacturer, model, year, class, cty) %>%
  filter(manufacturer == "hyundai") %>%
  arrange(manufacturer, model, year, class, cty)


#실행3_6  
library(dplyr)  # dplyr 패키지 준비

df_raw <- data.frame(var1 = c(1, 2, 3),
                     var2 = c(2, 3, 4))
df_raw

df_new <- rename(df_raw, v1 = var1)  # var1를 v1로 수정
df_new

df_new <- rename(df_new, v2 = var2)  # var2를 v2로 수정
df_new

# 실행 2_5 엑셀 파일 첫 번째 행이 변수명이 아닌 경우
library(readxl)  # readxl 패키지 준비 

df_exam_3 <- read_excel("chap2_excel_data.xlsx", col_names = F, sheet = 2)
df_exam_3

df_exam_3 <- rename(df_exam_3, ID = ...1) 
df_exam_3 <- rename(df_exam_3, grade = ...2) 
df_exam_3 <- rename(df_exam_3, gender1 = ...3) 
df_exam_3 <- rename(df_exam_3, gender2 = ...4) 
df_exam_3 <- rename(df_exam_3, mid = ...5) 
df_exam_3 <- rename(df_exam_3, final = ...6) 

df_exam_3 


#실행3_7
library(dplyr) # dplyr 패키지 준비
exam <- read.csv("chap3_csv_data.csv")  # 데이터 준비

#변수 추가하기
exam %>%
  mutate(total = math + english + science)  # 총합 변수 추가

#여러개 변수 추가하기
exam %>%
  mutate(total = math + english + science, # 총합 변수 추가
         mean = (math + english + science)/3)  # 총평균 변수 추가

#조건문으로 변수 추가하기
exam %>%
  mutate(test = ifelse(science >= 60, "pass", "fail"))
exam %>%
  mutate(test = ifelse(science >= 90, "A", ifelse(science >= 60, "B", "C"))) 

#변수를 추가한 데이터 만들기
exam2 <- exam %>%
  mutate(test = ifelse(science >= 90, "A", ifelse(science >= 60, "B", "C")),
         mean = (math + english + science)/3)
exam2


#연습3_5
#3-5-1
mpg <- as.data.frame(ggplot2::mpg) #mpg 데이터 불러오기

mpg_add <- mpg %>%
  mutate(total = cty + hwy, # 합산 변수 만들기
         mean = total/2) %>% # 평균 변수 만들기
  arrange(desc(mean))

#3-5-2
mean(mpg_add$mean)

mpg_add <- mpg_add %>%
  mutate( group = ifelse(mean >= 20.14957, "H", "L"))

table(mpg_add$group)

#3-5-3
mpg_add <- rename(mpg_add, city = cty) # cty를 city로 수정
mpg_add <- rename(mpg_add, highway = hwy) # hwy를 highway로 수정

head(mpg_add)