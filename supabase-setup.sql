-- ============================================================================
-- Battle Beyond Time (BGMI) 2026 - Supabase Database & Storage Setup
-- Run this entire script in your Supabase Dashboard -> SQL Editor
-- ============================================================================

create table if not exists public.registrations_bgmi (
    id uuid primary key default gen_random_uuid(),
    full_name text not null,
    email text not null,
    mobile_number text not null,
    college_name text not null,
    team_name text not null,
    team_leader_name text not null,
    number_of_members integer not null check (number_of_members >= 4 and number_of_members <= 4),
    member_names text not null,
    payment_screenshot_path text not null,
    payment_status text not null default 'pending' check (payment_status in ('pending', 'verified', 'rejected')),
    admin_notes text default '',
    verified_at timestamptz,
    created_at timestamptz not null default now()
);

create index if not exists registrations_bgmi_created_at_idx
    on public.registrations_bgmi (created_at desc);

create index if not exists registrations_bgmi_payment_status_idx
    on public.registrations_bgmi (payment_status);

grant usage on schema public to anon, authenticated;
grant insert on table public.registrations_bgmi to anon, authenticated;
grant select, update on table public.registrations_bgmi to authenticated;

alter table public.registrations_bgmi enable row level security;

drop policy if exists "Allow public registration insert" on public.registrations_bgmi;
create policy "Allow public registration insert"
    on public.registrations_bgmi
    for insert
    to anon, authenticated
    with check (
        payment_status = 'pending'
    );

drop policy if exists "Allow authenticated admins to view registrations" on public.registrations_bgmi;
create policy "Allow authenticated admins to view registrations"
    on public.registrations_bgmi
    for select
    to authenticated
    using (
        lower(auth.jwt() ->> 'email') in ('codexclub.alsj@gmail.com', 'annaleelawork@gmail.com')
    );

drop policy if exists "Allow authenticated admins to update registrations" on public.registrations_bgmi;
create policy "Allow authenticated admins to update registrations"
    on public.registrations_bgmi
    for update
    to authenticated
    using (
        lower(auth.jwt() ->> 'email') in ('codexclub.alsj@gmail.com', 'annaleelawork@gmail.com')
    )
    with check (
        lower(auth.jwt() ->> 'email') in ('codexclub.alsj@gmail.com', 'annaleelawork@gmail.com')
    );

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
    'payment-screenshots',
    'payment-screenshots',
    false,
    5242880,
    array['image/png', 'image/jpeg', 'image/jpg', 'image/webp']
)
on conflict (id) do update
set
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Allow public screenshot upload" on storage.objects;
create policy "Allow public screenshot upload"
    on storage.objects
    for insert
    to anon, authenticated
    with check (
        bucket_id = 'payment-screenshots'
    );

drop policy if exists "Allow authenticated admins to read screenshots" on storage.objects;
create policy "Allow authenticated admins to read screenshots"
    on storage.objects
    for select
    to authenticated
    using (
        bucket_id = 'payment-screenshots'
        and lower(auth.jwt() ->> 'email') in ('codexclub.alsj@gmail.com', 'annaleelawork@gmail.com')
    );
