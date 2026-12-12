-- =========================================================
-- Naseeha 006: chat security
-- From now on, chats are written only by the secure server function,
-- so nobody can fake an "assistant" message from the app.
-- Run after 005. Safe to run more than once.
-- =========================================================

-- The app can no longer insert chat rows directly
drop policy if exists "Users can create own chat messages" on public.chat_messages;
drop policy if exists "Users can create own chat sessions" on public.chat_sessions;

-- Users can still read and delete their own chats
drop policy if exists "Users can delete own chat messages" on public.chat_messages;
create policy "Users can delete own chat messages" on public.chat_messages
  for delete to authenticated using (auth.uid() = user_id);

-- Faster loading and rate-limit checks
create index if not exists chat_messages_session_idx
  on public.chat_messages (session_id, created_at);
create index if not exists chat_messages_user_created_idx
  on public.chat_messages (user_id, created_at);
create index if not exists chat_sessions_user_created_idx
  on public.chat_sessions (user_id, created_at desc);