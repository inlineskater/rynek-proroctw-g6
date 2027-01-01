-- ════════════════════════════════════════════════════════════════════════════
--  💬 Czat G6: players only (2027-01-01)
-- ════════════════════════════════════════════════════════════════════════════
--  Automatic posts had outnumbered people's messages (114 of 201). The Bank's
--  🏛️ RPP note, 🌾 Ogródek events and 🎪 Festyn no longer post to the chat:
--  that code is gone from bank-rpp-notes.sql, farm-world-events.sql and
--  farm-granary-festival.sql, and each still shows in its own tab. This file
--  clears what they had already posted. Automatic posts went out from the admin
--  profile under a made-up nick, so the admin's own messages are untouched.
--  Idempotent.
DELETE FROM public.chat_messages
 WHERE recipient_id IS NULL
   AND sender_nick IN ('🏛️ RPP G6', '🌾 Ogródek', '🗳️ Głos Biura')
   AND sender_id IN (SELECT id FROM public.profiles WHERE is_admin);
