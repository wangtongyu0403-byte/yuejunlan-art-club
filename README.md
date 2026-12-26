# 《此心昭昭》项目部署与 APK 打包指南

本压缩包已预配置好你的 Supabase 云端信息（仅使用公开 Publishable Key，不含任何 Secret Key）：
- Project URL: `https://foubupwyjxvhcqlptcdl.supabase.co`
- 小组 ID / 暗号: `moon`

---

## 一、先确认 Supabase 状态（解决之前看到的 Unhealthy）
1. 登录 Supabase 控制台，打开 `Moon Yue` 项目。
2. 如果项目处于 **Paused（休眠）** 或 **Unhealthy**，点击页面上的 **Restore** 按钮等待 1~2 分钟恢复即可（**不要重建项目，也不要重新执行初始化 SQL**）。
3. 打开应用后，点击右上角「设置（滑块图标）-> 重新检测云端」，即可直接测试 `profiles` 和 `checkins` 两张表是否读写正常。

---

## 二、两种最简单的交付给 10 个人使用的方式

### 方式 A：零本地环境自动生成安卓 APK（推荐！不用装 Android Studio）
压缩包内已内置 `.github/workflows/build-apk.yml`：
1. 在 GitHub 新建一个仓库（公开或私有均可），把本压缩包解压后的**全部文件**上传到仓库根目录。
2. 进入仓库顶部的 **Actions** 标签页，等待 `Build Android APK` 自动跑完（约 2~3 分钟）。
3. 在页面底部 **Artifacts** 中下载 `moon-art-club-debug-apk`，解压后就是可以直接发到微信群给 10 个人安装的 `app-debug.apk`！

### 方式 B：1 分钟部署为安卓桌面应用（PWA 备选方案）
1. 打开任意静态托管平台（如 Netlify Drop、Vercel 或 Cloudflare Pages），直接拖入本压缩包里的 `www` 文件夹。
2. 把生成的 `https://...` 链接发到群里，大家用安卓 Chrome 打开后，点击浏览器右上角菜单 **「添加到主屏幕 / 安装应用」**，即可像原生 APP 一样全屏打开使用。

---

## 三、如何邀请其他 9 位成员使用
1. 大家安装打开 APP 后，点击 **「新成员加入」**。
2. 小组暗号填：`moon`（默认已填好）。
3. 填写自己的昵称、设置一个 **4 位个人暗号**（防止别人误改你的昵称或头像）、选好或上传头像即可。
4. 以后在「我的资料」页修改昵称或上传头像，会自动同步到所有人的手机上；每天每人限打卡 1 次。
