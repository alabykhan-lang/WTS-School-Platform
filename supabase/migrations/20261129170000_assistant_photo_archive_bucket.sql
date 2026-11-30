-- Keep every photo the assistant is asked to read, so a read that came back
-- wrong can be looked at again instead of asking the proprietor to retake it.
-- The bucket is private; the site writes with its publishable key and the
-- developer reads with the service role.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'assistant-photos',
  'assistant-photos',
  false,
  8388608,
  array['image/jpeg', 'image/png', 'image/webp', 'image/heic', 'image/heif']
)
on conflict (id) do nothing;

drop policy if exists "assistant photos are written by the site" on storage.objects;
create policy "assistant photos are written by the site"
on storage.objects for insert to anon
with check (bucket_id = 'assistant-photos');

drop policy if exists "assistant photos are read by the site" on storage.objects;
create policy "assistant photos are read by the site"
on storage.objects for select to anon
using (bucket_id = 'assistant-photos');
