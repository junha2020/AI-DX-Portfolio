 #set page(
  paper: "a4",
  margin: (x: 2cm, y: 2.5cm),
)
#set text(
  font: ("New Computer Modern", "NanumGothic"), // 한글 폰트 필요시 변경
  size: 11pt,
  lang: "ko"
)

#let title(content) = {
  set text(size: 2em, weight: "bold", fill: rgb("#333333"))
  align(center, content)
  v(1em)
}

#let project_box(title, desc, tools) = {
  block(
    fill: rgb("#f9f9f9"),
    stroke: (left: 4pt + rgb("#4285F4")),
    inset: 12pt,
    radius: 4pt,
    width: 100%,
    [
      #text(weight: "bold", size: 1.2em, title) \
      #v(0.5em)
      #desc \
      #v(0.5em)
      #text(style: "italic", fill: rgb("#666666"), tools)
    ]
  )
}

// --- 문서 시작 ---

#title[AI-DX Portfolio]

#align(center)[
  *김준하 (Junha Kim)* \
  대구가톨릭대학교 사이버보안전공 \
  #link("https://github.com/junha2020")[GitHub: junha2020]
]

#v(2em)

= 👋 소개
안녕하세요! 데이터 분석과 웹 개발에 관심이 많은 26년 졸업 예정 대학생 김준하입니다. \
이 포트폴리오는 수업 및 개인 프로젝트를 통해 진행한 데이터 분석 결과물들을 정리한 것입니다.

#v(1em)

= 📂 프로젝트 목록

#v(1em)

#project_box(
  "카페 상권 데이터 분석 & 시각화",
  [
    가상(혹은 수집된) 카페 데이터를 활용하여 지역별 카페 수, 인구, 매출 간의 관계를 분석했습니다.
    - **데이터 전처리**: 결측치 처리(Mean Imputation) 및 IQR 방식을 이용한 이상치(Outlier) 제거
    - **시각화**: Matplotlib을 활용한 Boxplot 및 산점도 분석
    - **인사이트**: 특정 지역의 인구 대비 카페 수와 매출의 상관관계 도출
  ],
  "Tools: Python, Pandas, Matplotlib, NumPy"
)

#v(1em)

#project_box(
  "타이타닉 생존자 분석 (Titanic Analysis)",
  [
    Seaborn 내장 데이터셋인 'Titanic'을 활용하여 탑승객의 생존율에 영향을 미치는 요인을 분석했습니다.
    - **분석 내용**: 객실 등급(Pclass), 성별(Sex), 연령(Age)에 따른 생존율 차이 분석
    - **시각화**: `groupby`를 활용한 데이터 집계 및 선 그래프(Line Plot) 시각화
    - **결과**: 객실 등급이 높을수록, 여성일수록 생존율이 높은 경향 확인
  ],
  "Tools: Python, Pandas, Seaborn"
)

#v(1em)

#project_box(
  "팁(Tip) 데이터 상관관계 분석",
  [
    레스토랑의 팁 데이터를 분석하여 결제 금액, 성별, 요일 등이 팁에 미치는 영향을 파악했습니다.
    - **데이터 가공**: 컬럼명 한글화 및 불필요한 데이터 정리
    - **상관 분석**: `heatmap`을 통해 변수 간의 상관계수 시각화
    - **시각화**: 요일별 팁 분포를 확인하기 위한 Boxplot 활용
  ],
  "Tools: Python, Seaborn, Matplotlib"
)

#v(1em)

#project_box(
  "서울시 공공데이터 (따릉이 & 고궁) 시계열 분석",
  [
    서울시 공공자전거(따릉이) 대여 건수와 5대 궁궐 관람객 수 데이터를 활용한 시계열 분석입니다.
    - **시계열 처리**: 날짜 데이터(`datetime`) 변환 및 월별/요일별 그룹화
    - **트렌드 분석**: 월별 대여 건수 및 관람객 수 추이 시각화
    - **데이터 병합**: 여러 궁궐의 데이터를 통합하여 월별 총 관람객 추이 비교
  ],
  "Tools: Python, Pandas, Matplotlib"
)

#v(2em)
#line(length: 100%, stroke: 0.5pt + gray)
#align(center)[
  _Last Updated: 2026-02_
]