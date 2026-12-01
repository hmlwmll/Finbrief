# 머니포켓 · moneypocket

오늘의 금융시장 동향을 하루 5분, 주머니에 쏙 담는 웹 프로토타입입니다.
금융을 공부하고 싶은 사람과 금융권 취업을 준비하는 사람을 위한 브리핑으로,
딱딱한 뉴스 대신 부드러운 톤으로 읽히도록 만들었습니다.
단일 HTML 파일(`index.html`)에 CSS·JS가 모두 들어 있고, 로그인·저장만 Supabase(CDN)에서 가져옵니다.

- 공개 주소: https://hmlwmll.github.io/Finbrief/
- 아이콘: 주머니(포켓) 심볼 — 브라우저 탭(SVG 파비콘)과 아이폰 홈 화면(apple-touch-icon PNG)용

## 기능

- 오늘의 금융 지표 3종 (기준금리 3.25%, 국고채 3년 3.622%, 10년 3.790%)
- 오늘의 금융 이슈 카드 4건 (T+1 결제주기, 망분리 규제 TF, 토큰증권 2월 시행, 기준금리)
- 카테고리 필터(전체 / 자본시장·STO / 금융정책·규제 / 거시·금리)와 `내 포켓`(스크랩함) 탭
- 카드의 `포켓에 담기` 토글, `면접·공부 포인트 보기` 펼침
  (1분 답변 포인트 · 예상 꼬리질문 · 내 한 줄 메모)
- 로그인 모달 — 이메일 + 비밀번호로 로그인 / 회원가입 (Supabase Auth)
  · 로그인하면 헤더가 `이메일 앞부분` + `로그아웃`으로 바뀌고, 새로고침해도 로그인이 유지됩니다.
  · 회원가입 후 메일 인증이 필요하면 "메일함에서 인증 링크를 누른 뒤 로그인해 주세요" 안내가 뜹니다.
  · 구글 로그인 버튼은 Supabase 대시보드에서 Google OAuth를 켠 뒤 연결할 예정입니다(현재 '준비 중').
- 로그인 전 스크랩·메모는 브라우저 localStorage, 로그인 후에는 Supabase `scraps`·`memos` 테이블에 저장
- 로그인 시 브라우저에 있던 스크랩·메모는 계정으로 한 번 옮겨집니다(옮긴 뒤 로컬 사본은 비움)
- DB 테이블이 아직 없거나 연결이 안 되면 UI는 그대로 두고 "이 브라우저에 저장할게요" 안내만 띄웁니다

## Supabase 설정

1. SQL Editor에서 [`supabase-schema.sql`](supabase-schema.sql)을 실행 (표 + RLS 정책 생성)
2. Authentication → URL Configuration 의 `Site URL`·`Redirect URLs`에 `https://hmlwmll.github.io/Finbrief/` 추가
   (인증 메일 링크가 이 주소로 돌아옵니다)
3. 프로젝트 URL과 Publishable Key는 `index.html` 상단 `SUPABASE_URL` / `SUPABASE_KEY` 에 들어 있습니다.
