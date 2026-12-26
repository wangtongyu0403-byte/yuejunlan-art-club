-- 【可选增量 SQL】无需重建表，仅在需要服务端校验每日限打卡 1 次或保存个人暗号时执行
-- 如果你的 profiles / checkins 表已经建好且能正常读写，可先不执行本脚本。

ALTER TABLE public.profiles
  ADD COLUMN IF NOT EXISTS pin text;

-- 确保每人每天只能打卡一条（若表里已有重复日期数据，需先清理后再建唯一索引）
CREATE UNIQUE INDEX IF NOT EXISTS uniq_checkins_user_day
  ON public.checkins (group_id, user_id, day);
