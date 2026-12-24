-- Run in Supabase SQL Editor. Create the first user in Authentication > Users,
-- then add that user's UUID as an admin in the final INSERT statement.
create table public.profiles(id uuid primary key references auth.users(id) on delete cascade, full_name text not null, role text not null check(role in ('admin','teacher')));
create table public.students(id uuid primary key default gen_random_uuid(),student_no text unique not null,full_name text not null,class_name text not null,created_at timestamptz default now());
create table public.assessment_scores(id uuid primary key default gen_random_uuid(),student_id uuid not null references public.students(id) on delete cascade,subject text not null check(subject in ('English Language','Mathematics','Science','Social Studies','Computing','Creative Arts','Career Technology','RME')),academic_year text not null,term text not null check(term in ('Term 1','Term 2','Term 3')),class_score numeric(5,2) not null check(class_score between 0 and 30),exam_score numeric(5,2) not null check(exam_score between 0 and 70),total_score numeric(5,2) generated always as (class_score+exam_score) stored,grade text not null,interpretation text not null,entered_by uuid references auth.users(id),created_at timestamptz default now(),unique(student_id,subject,academic_year,term));
alter table public.profiles enable row level security; alter table public.students enable row level security; alter table public.assessment_scores enable row level security;
create policy "profile read" on public.profiles for select to authenticated using(true);
create policy "student read" on public.students for select to authenticated using(true);
create policy "student insert" on public.students for insert to authenticated with check(exists(select 1 from public.profiles p where p.id=auth.uid() and p.role in ('admin','teacher')));
create policy "score read" on public.assessment_scores for select to authenticated using(true);
create policy "score write" on public.assessment_scores for all to authenticated using(exists(select 1 from public.profiles p where p.id=auth.uid() and p.role in ('admin','teacher'))) with check(exists(select 1 from public.profiles p where p.id=auth.uid() and p.role in ('admin','teacher')));
-- After creating the first Auth user, run:
-- insert into public.profiles(id,full_name,role) values('AUTH_USER_UUID','School Administrator','admin');
