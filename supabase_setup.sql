-- 메모장용 테이블 생성 (Supabase SQL Editor에서 실행)
create table if not exists notes (
  id int primary key,
  content text not null default '',
  updated_at timestamptz not null default now()
);

-- 초기 행 하나 생성 (공용 메모 1개)
insert into notes (id, content)
values (1, '')
on conflict (id) do nothing;

-- RLS 활성화
alter table notes enable row level security;

-- 로그인 없이(anon 키로) 읽기/쓰기 허용 (공용 메모장이므로)
create policy "anon can read notes"
  on notes for select
  to anon
  using (true);

create policy "anon can update notes"
  on notes for update
  to anon
  using (true)
  with check (true);
