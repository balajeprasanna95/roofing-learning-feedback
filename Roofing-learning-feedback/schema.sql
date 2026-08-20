-- ============================================================
-- Roofing Learning Hours — anonymous feedback table
-- Columns are question-numbered to match the form 1:1.
-- Anonymity is enforced by the database:
--   * the anon (public) role may INSERT and nothing else
--   * no SELECT policy for anon, so responses can't be read
--     with the public key
--   * no name / email / IP is ever stored
-- ============================================================

create table if not exists public.roofing_learning_feedback (
  id                       uuid primary key default gen_random_uuid(),
  submitted_at             timestamptz not null default now(),
  session                  text not null,
  q1_will_join_again       text not null,                                   -- Yes / No
  q2_overall_value         int  not null check (q2_overall_value between 1 and 5),
  q3_relevance             int  not null check (q3_relevance     between 1 and 5),
  q4_clarity               int  not null check (q4_clarity       between 1 and 5),
  q5_too_technical         text not null,                                   -- Yes / No
  q5_too_technical_reason  text not null,
  q6_learned_applicable    text not null,                                   -- Yes / Somewhat / Not really
  q7_most_useful           text not null,
  q8_improvements          text not null,
  q9_topic_suggestions     text not null,
  q10_anything_else        text not null
);

alter table public.roofing_learning_feedback enable row level security;

drop policy if exists "anon can insert feedback" on public.roofing_learning_feedback;
create policy "anon can insert feedback"
  on public.roofing_learning_feedback
  for insert to anon
  with check (true);

grant insert on public.roofing_learning_feedback to anon;

-- Read responses (admin only) from the Supabase dashboard, or:
--   select * from public.roofing_learning_feedback order by submitted_at desc;
