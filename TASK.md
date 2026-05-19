# TASK: 전화번호 관리 시스템 구현

## 진행 상태 범례
- [ ] 미완료
- [x] 완료

---

## 1단계: 프로젝트 초기 설정

- [x] 1.1 Next.js 프로젝트 생성 (`npx create-next-app@latest`)
- [x] 1.2 필요한 패키지 설치 (`@supabase/supabase-js`)
- [x] 1.3 `.env.local` 파일 생성 및 Supabase 환경변수 설정
  - `NEXT_PUBLIC_SUPABASE_URL`
  - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
- [x] 1.4 Supabase 클라이언트 모듈 작성 (`lib/supabase.js`)

---

## 2단계: Supabase 데이터베이스 설정

- [ ] 2.1 Supabase 프로젝트 생성
- [ ] 2.2 `contacts` 테이블 생성

  ```sql
  create table contacts (
    id uuid primary key default gen_random_uuid(),
    name text not null,
    phone text not null,
    created_at timestamptz default now()
  );
  ```

- [ ] 2.3 RLS(Row Level Security) 정책 설정 — 인증 없이 전체 읽기/쓰기 허용

---

## 3단계: API 라우트 구현

- [x] 3.1 `GET /api/contacts` — 전체 연락처 조회
- [x] 3.2 `POST /api/contacts` — 새 연락처 생성
- [x] 3.3 `PUT /api/contacts/[id]` — 연락처 수정
- [x] 3.4 `DELETE /api/contacts/[id]` — 연락처 삭제

---

## 4단계: UI 구현

- [x] 4.1 연락처 목록 테이블 컴포넌트
- [x] 4.2 연락처 추가 폼 (이름, 전화번호 입력 + 저장/취소)
- [x] 4.3 연락처 수정 폼 (인라인 편집)
- [x] 4.4 연락처 삭제 버튼 및 확인 처리
- [x] 4.5 로딩 상태 및 에러 메시지 표시
- [x] 4.6 반응형 레이아웃 적용

---

## 5단계: 배포

- [ ] 5.1 GitHub 저장소 생성 및 코드 푸시
- [ ] 5.2 Vercel 프로젝트 연결
- [ ] 5.3 Vercel 환경변수 설정 (Supabase URL, ANON KEY)
- [ ] 5.4 배포 확인 및 동작 테스트
