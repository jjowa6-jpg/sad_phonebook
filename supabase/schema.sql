-- 테이블 생성
create table if not exists contacts (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  phone text not null,
  created_at timestamptz default now()
);

-- RLS 비활성화 (로그인 없이 접근 허용)
alter table contacts disable row level security;

-- 전체 연락처 조회
create or replace function get_all_contacts()
returns setof contacts
language sql
as $$
  select * from contacts order by created_at desc;
$$;

-- 연락처 추가
create or replace function insert_contact(p_name text, p_phone text)
returns contacts
language sql
as $$
  insert into contacts (name, phone)
  values (p_name, p_phone)
  returning *;
$$;

-- 연락처 수정
create or replace function update_contact(p_id uuid, p_name text, p_phone text)
returns contacts
language sql
as $$
  update contacts
  set name = p_name, phone = p_phone
  where id = p_id
  returning *;
$$;

-- 연락처 삭제
create or replace function delete_contact(p_id uuid)
returns void
language sql
as $$
  delete from contacts where id = p_id;
$$;
