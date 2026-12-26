-- 在 Supabase 的 SQL Editor 中执行以下两行，即可把原有成员和打卡记录平滑迁移到新小组 ID: moon
UPDATE public.profiles SET group_id = 'moon' WHERE group_id = 'yuejunlan-art-club';
UPDATE public.checkins SET group_id = 'moon' WHERE group_id = 'yuejunlan-art-club';
