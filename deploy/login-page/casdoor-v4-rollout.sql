-- ============================================================================
-- Timecho Casdoor 登录页定制 · v4.32.0 rollout（最终版）
-- 来源：预览实例 192.168.99.22:18007 上已验收的 application.form_css / form_css_mobile
-- 覆盖：13 个应用（owner='admin'）　不改 form_side_html
-- 用法：psql -U admin -d casdoor -v ON_ERROR_STOP=1 -f 本文件
-- 回滚：从升级前 pg_dump 恢复 application 表
-- ============================================================================
SET client_encoding = 'UTF8';
BEGIN;

-- ai-gateway  css=10911  mobile=11368
UPDATE application SET
  form_css        = $css$/* ===== door 登录页 · 桌面版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

/* -- 1. 登录页范围内强制浅色（v4 可能被判为 dark 主题）-- */
html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;background:#fff!important;}

/* -- 2. 页面骨架 -- */
.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:64px 13px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:24px!important;height:24px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:24px 24px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;flex:1!important;display:flex!important;align-items:stretch!important;justify-content:center!important;width:100%!important;position:relative!important;}
.login-content>div{max-width:76rem!important;width:100%!important;margin:0!important;}
.login-panel{margin:0 auto!important;padding:clamp(1.5rem,4vw,3.5rem) clamp(1.5rem,4.5vw,4rem)!important;box-sizing:border-box!important;width:100%!important;max-width:76rem!important;min-height:100vh!important;display:grid!important;grid-template-columns:minmax(0,1.25fr) minmax(0,1fr)!important;gap:clamp(2rem,6vw,6rem)!important;align-items:center!important;border:0!important;border-radius:0!important;background:transparent!important;box-shadow:none!important;overflow:visible!important;}
.side-image{display:block!important;width:500px!important;max-width:100%!important;min-width:0!important;border:0!important;align-self:center!important;}
.login-form{width:100%!important;max-width:26.25rem!important;min-width:0!important;justify-self:center!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;padding:clamp(1.5rem,3vw,2.5rem)!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 30px 45px -30px,rgba(0,0,0,.1) 0 18px 36px -18px!important;box-sizing:border-box!important;--tc-micro-size:.5rem;--tc-micro-mb:1.5rem;--tc-title-size:2rem;--tc-title-lh:1.2;--tc-sub-size:.75rem;--tc-sub-mt:.625rem;--tc-sub-mb:1.5rem;--tc-micro-label:"YOUR KEYS, CONNECTED.";}

/* -- 3. 表单卡片内部 -- */
.login-form form{width:20rem!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}

/* -- 4. 窄屏回退（与 v3 桌面版一致）-- */
@media (max-width:900px){.login-panel{grid-template-columns:minmax(0,1fr)!important;gap:0!important;padding:1.5rem 1.25rem!important;}.side-image{display:none!important;}.login-form{justify-self:center!important;}}
@media (max-width:700px){.login-form{max-width:100%!important;padding:1.5rem!important;}}/* v4 token 修正：shadcn 的 --primary 不是品牌蓝，且 --primary-foreground 是深色 */
.login-form .login-button{background:#495AD4!important;color:#fff!important;border:0!important;box-shadow:none!important;}
.login-form .login-button:hover{background:#3a49bd!important;}
.login-form .login-button *{color:#fff!important;}
.login-form [role="checkbox"]{width:16px!important;height:16px!important;border:0!important;border-radius:3px!important;background:#495AD4!important;color:#fff!important;box-shadow:none!important;}
.login-form [role="checkbox"][data-state="unchecked"]{background:#fff!important;border:1px solid #d5dbe6!important;}
.login-form [role="checkbox"] svg{width:11px!important;height:11px!important;stroke:#fff!important;stroke-width:3.5!important;color:#fff!important;fill:none!important;}
$css$,
  form_css_mobile = $mob$/* ===== door 登录页 · 移动端版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;flex:1 1 auto!important;display:flex!important;background:#fff!important;width:100%!important;min-width:0!important;max-width:100%!important;}

.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:20px 16px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:22px!important;height:22px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:22px 22px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;width:100%!important;min-width:0!important;min-height:100vh!important;display:flex!important;flex-direction:column!important;flex:1!important;box-sizing:border-box!important;overflow-x:hidden!important;}
.login-content>div{max-width:none!important;width:100%!important;margin:0!important;display:flex!important;flex-direction:column!important;flex:1 1 auto!important;min-width:0!important;}
.login-content::after{content:"© 2026 天谋科技 · Timecho";display:block;padding:.25rem 1rem 1.25rem;text-align:center;font-size:.625rem;letter-spacing:.06em;color:#64748D;}
.login-panel{flex:1 1 auto!important;display:flex!important;flex-direction:column!important;gap:1.25rem!important;width:100%!important;max-width:none!important;min-height:0!important;margin:0!important;padding:1.25rem 1rem 0!important;background:#fff!important;border:0!important;border-radius:0!important;box-shadow:none!important;overflow:visible!important;box-sizing:border-box!important;}
.side-image{display:block!important;width:100%!important;min-width:0!important;border:0!important;align-self:stretch!important;}
.tc-story{min-height:0!important;padding:0!important;gap:0!important;}
.tc-story-copy,.tc-map,.tc-story-bottom{display:none!important;}
.tc-story-brand{gap:.875rem!important;}
.tc-story-brand img{height:1.5rem!important;}
.tc-story-brand div{padding-left:.875rem!important;}
.tc-story-brand b{font-size:.6875rem!important;}
.tc-story-brand small{font-size:.4375rem!important;letter-spacing:.12em!important;}
.login-form{width:100%!important;max-width:none!important;min-width:0!important;margin:auto 0!important;padding:1.25rem!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 22px 40px -28px,rgba(0,0,0,.1) 0 12px 28px -18px!important;box-sizing:border-box!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;--tc-micro-size:.4375rem;--tc-micro-mb:1rem;--tc-title-size:1.5rem;--tc-title-lh:1.25;--tc-sub-size:.75rem;--tc-sub-mt:.5rem;--tc-sub-mb:1.25rem;--tc-micro-label:"YOUR KEYS, CONNECTED.";}

/* -- formSideHtml 的共享组件样式在 v4 移动端不会被注入（Casdoor v4 移动端完全不渲染 side-image），此处补齐 -- */
.login-logo-box,.panel-logo{display:none!important;}
.login-form::before{content:var(--tc-micro-label,"YOUR IDENTITY, CONNECTED.");order:-3;display:block;width:100%;margin-bottom:var(--tc-micro-mb,1.5rem);font-size:var(--tc-micro-size,.5rem);letter-spacing:.14em;color:#64748D;text-align:left;}
.login-form::after{content:"欢迎回来";order:-2;display:block;width:100%;font-size:var(--tc-title-size,2rem);font-weight:300;line-height:var(--tc-title-lh,1.2);letter-spacing:-.02em;color:#061B31;text-align:left;}
.login-form>div::before{content:"请登录您的账号以继续";display:block;margin:var(--tc-sub-mt,.625rem) 0 var(--tc-sub-mb,1.5rem);font-size:var(--tc-sub-size,.75rem);line-height:1.6;color:#64748D;text-align:left;}
.provider-img{width:22px!important;height:22px!important;margin:0!important;border-radius:0!important;content:url("https://door.infra.timecho.com/cdn/social_lark.png");object-fit:contain;}

.login-form form{width:100%!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}$mob$
 WHERE owner = 'admin' AND name = 'ai-gateway';

-- app-built-in  css=10870  mobile=11327
UPDATE application SET
  form_css        = $css$/* ===== door 登录页 · 桌面版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

/* -- 1. 登录页范围内强制浅色（v4 可能被判为 dark 主题）-- */
html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;background:#fff!important;}

/* -- 2. 页面骨架 -- */
.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:64px 13px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:24px!important;height:24px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:24px 24px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;flex:1!important;display:flex!important;align-items:stretch!important;justify-content:center!important;width:100%!important;position:relative!important;}
.login-content>div{max-width:76rem!important;width:100%!important;margin:0!important;}
.login-panel{margin:0 auto!important;padding:clamp(1.5rem,4vw,3.5rem) clamp(1.5rem,4.5vw,4rem)!important;box-sizing:border-box!important;width:100%!important;max-width:76rem!important;min-height:100vh!important;display:grid!important;grid-template-columns:minmax(0,1.25fr) minmax(0,1fr)!important;gap:clamp(2rem,6vw,6rem)!important;align-items:center!important;border:0!important;border-radius:0!important;background:transparent!important;box-shadow:none!important;overflow:visible!important;}
.side-image{display:block!important;width:500px!important;max-width:100%!important;min-width:0!important;border:0!important;align-self:center!important;}
.login-form{width:100%!important;max-width:26.25rem!important;min-width:0!important;justify-self:center!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;padding:clamp(1.5rem,3vw,2.5rem)!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 30px 45px -30px,rgba(0,0,0,.1) 0 18px 36px -18px!important;box-sizing:border-box!important;--tc-micro-size:.5rem;--tc-micro-mb:1.5rem;--tc-title-size:2rem;--tc-title-lh:1.2;--tc-sub-size:.75rem;--tc-sub-mt:.625rem;--tc-sub-mb:1.5rem;}

/* -- 3. 表单卡片内部 -- */
.login-form form{width:20rem!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}

/* -- 4. 窄屏回退（与 v3 桌面版一致）-- */
@media (max-width:900px){.login-panel{grid-template-columns:minmax(0,1fr)!important;gap:0!important;padding:1.5rem 1.25rem!important;}.side-image{display:none!important;}.login-form{justify-self:center!important;}}
@media (max-width:700px){.login-form{max-width:100%!important;padding:1.5rem!important;}}/* v4 token 修正：shadcn 的 --primary 不是品牌蓝，且 --primary-foreground 是深色 */
.login-form .login-button{background:#495AD4!important;color:#fff!important;border:0!important;box-shadow:none!important;}
.login-form .login-button:hover{background:#3a49bd!important;}
.login-form .login-button *{color:#fff!important;}
.login-form [role="checkbox"]{width:16px!important;height:16px!important;border:0!important;border-radius:3px!important;background:#495AD4!important;color:#fff!important;box-shadow:none!important;}
.login-form [role="checkbox"][data-state="unchecked"]{background:#fff!important;border:1px solid #d5dbe6!important;}
.login-form [role="checkbox"] svg{width:11px!important;height:11px!important;stroke:#fff!important;stroke-width:3.5!important;color:#fff!important;fill:none!important;}
$css$,
  form_css_mobile = $mob$/* ===== door 登录页 · 移动端版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;flex:1 1 auto!important;display:flex!important;background:#fff!important;width:100%!important;min-width:0!important;max-width:100%!important;}

.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:20px 16px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:22px!important;height:22px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:22px 22px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;width:100%!important;min-width:0!important;min-height:100vh!important;display:flex!important;flex-direction:column!important;flex:1!important;box-sizing:border-box!important;overflow-x:hidden!important;}
.login-content>div{max-width:none!important;width:100%!important;margin:0!important;display:flex!important;flex-direction:column!important;flex:1 1 auto!important;min-width:0!important;}
.login-content::after{content:"© 2026 天谋科技 · Timecho";display:block;padding:.25rem 1rem 1.25rem;text-align:center;font-size:.625rem;letter-spacing:.06em;color:#64748D;}
.login-panel{flex:1 1 auto!important;display:flex!important;flex-direction:column!important;gap:1.25rem!important;width:100%!important;max-width:none!important;min-height:0!important;margin:0!important;padding:1.25rem 1rem 0!important;background:#fff!important;border:0!important;border-radius:0!important;box-shadow:none!important;overflow:visible!important;box-sizing:border-box!important;}
.side-image{display:block!important;width:100%!important;min-width:0!important;border:0!important;align-self:stretch!important;}
.tc-story{min-height:0!important;padding:0!important;gap:0!important;}
.tc-story-copy,.tc-map,.tc-story-bottom{display:none!important;}
.tc-story-brand{gap:.875rem!important;}
.tc-story-brand img{height:1.5rem!important;}
.tc-story-brand div{padding-left:.875rem!important;}
.tc-story-brand b{font-size:.6875rem!important;}
.tc-story-brand small{font-size:.4375rem!important;letter-spacing:.12em!important;}
.login-form{width:100%!important;max-width:none!important;min-width:0!important;margin:auto 0!important;padding:1.25rem!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 22px 40px -28px,rgba(0,0,0,.1) 0 12px 28px -18px!important;box-sizing:border-box!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;--tc-micro-size:.4375rem;--tc-micro-mb:1rem;--tc-title-size:1.5rem;--tc-title-lh:1.25;--tc-sub-size:.75rem;--tc-sub-mt:.5rem;--tc-sub-mb:1.25rem;}

/* -- formSideHtml 的共享组件样式在 v4 移动端不会被注入（Casdoor v4 移动端完全不渲染 side-image），此处补齐 -- */
.login-logo-box,.panel-logo{display:none!important;}
.login-form::before{content:var(--tc-micro-label,"YOUR IDENTITY, CONNECTED.");order:-3;display:block;width:100%;margin-bottom:var(--tc-micro-mb,1.5rem);font-size:var(--tc-micro-size,.5rem);letter-spacing:.14em;color:#64748D;text-align:left;}
.login-form::after{content:"欢迎回来";order:-2;display:block;width:100%;font-size:var(--tc-title-size,2rem);font-weight:300;line-height:var(--tc-title-lh,1.2);letter-spacing:-.02em;color:#061B31;text-align:left;}
.login-form>div::before{content:"请登录您的账号以继续";display:block;margin:var(--tc-sub-mt,.625rem) 0 var(--tc-sub-mb,1.5rem);font-size:var(--tc-sub-size,.75rem);line-height:1.6;color:#64748D;text-align:left;}
.provider-img{width:22px!important;height:22px!important;margin:0!important;border-radius:0!important;content:url("https://door.infra.timecho.com/cdn/social_lark.png");object-fit:contain;}

.login-form form{width:100%!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}$mob$
 WHERE owner = 'admin' AND name = 'app-built-in';

-- directus  css=10914  mobile=11371
UPDATE application SET
  form_css        = $css$/* ===== door 登录页 · 桌面版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

/* -- 1. 登录页范围内强制浅色（v4 可能被判为 dark 主题）-- */
html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;background:#fff!important;}

/* -- 2. 页面骨架 -- */
.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:64px 13px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:24px!important;height:24px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:24px 24px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;flex:1!important;display:flex!important;align-items:stretch!important;justify-content:center!important;width:100%!important;position:relative!important;}
.login-content>div{max-width:76rem!important;width:100%!important;margin:0!important;}
.login-panel{margin:0 auto!important;padding:clamp(1.5rem,4vw,3.5rem) clamp(1.5rem,4.5vw,4rem)!important;box-sizing:border-box!important;width:100%!important;max-width:76rem!important;min-height:100vh!important;display:grid!important;grid-template-columns:minmax(0,1.25fr) minmax(0,1fr)!important;gap:clamp(2rem,6vw,6rem)!important;align-items:center!important;border:0!important;border-radius:0!important;background:transparent!important;box-shadow:none!important;overflow:visible!important;}
.side-image{display:block!important;width:500px!important;max-width:100%!important;min-width:0!important;border:0!important;align-self:center!important;}
.login-form{width:100%!important;max-width:26.25rem!important;min-width:0!important;justify-self:center!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;padding:clamp(1.5rem,3vw,2.5rem)!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 30px 45px -30px,rgba(0,0,0,.1) 0 18px 36px -18px!important;box-sizing:border-box!important;--tc-micro-size:.5rem;--tc-micro-mb:1.5rem;--tc-title-size:2rem;--tc-title-lh:1.2;--tc-sub-size:.75rem;--tc-sub-mt:.625rem;--tc-sub-mb:1.5rem;--tc-micro-label:"YOUR CONTENT, CONNECTED.";}

/* -- 3. 表单卡片内部 -- */
.login-form form{width:20rem!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}

/* -- 4. 窄屏回退（与 v3 桌面版一致）-- */
@media (max-width:900px){.login-panel{grid-template-columns:minmax(0,1fr)!important;gap:0!important;padding:1.5rem 1.25rem!important;}.side-image{display:none!important;}.login-form{justify-self:center!important;}}
@media (max-width:700px){.login-form{max-width:100%!important;padding:1.5rem!important;}}/* v4 token 修正：shadcn 的 --primary 不是品牌蓝，且 --primary-foreground 是深色 */
.login-form .login-button{background:#495AD4!important;color:#fff!important;border:0!important;box-shadow:none!important;}
.login-form .login-button:hover{background:#3a49bd!important;}
.login-form .login-button *{color:#fff!important;}
.login-form [role="checkbox"]{width:16px!important;height:16px!important;border:0!important;border-radius:3px!important;background:#495AD4!important;color:#fff!important;box-shadow:none!important;}
.login-form [role="checkbox"][data-state="unchecked"]{background:#fff!important;border:1px solid #d5dbe6!important;}
.login-form [role="checkbox"] svg{width:11px!important;height:11px!important;stroke:#fff!important;stroke-width:3.5!important;color:#fff!important;fill:none!important;}
$css$,
  form_css_mobile = $mob$/* ===== door 登录页 · 移动端版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;flex:1 1 auto!important;display:flex!important;background:#fff!important;width:100%!important;min-width:0!important;max-width:100%!important;}

.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:20px 16px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:22px!important;height:22px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:22px 22px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;width:100%!important;min-width:0!important;min-height:100vh!important;display:flex!important;flex-direction:column!important;flex:1!important;box-sizing:border-box!important;overflow-x:hidden!important;}
.login-content>div{max-width:none!important;width:100%!important;margin:0!important;display:flex!important;flex-direction:column!important;flex:1 1 auto!important;min-width:0!important;}
.login-content::after{content:"© 2026 天谋科技 · Timecho";display:block;padding:.25rem 1rem 1.25rem;text-align:center;font-size:.625rem;letter-spacing:.06em;color:#64748D;}
.login-panel{flex:1 1 auto!important;display:flex!important;flex-direction:column!important;gap:1.25rem!important;width:100%!important;max-width:none!important;min-height:0!important;margin:0!important;padding:1.25rem 1rem 0!important;background:#fff!important;border:0!important;border-radius:0!important;box-shadow:none!important;overflow:visible!important;box-sizing:border-box!important;}
.side-image{display:block!important;width:100%!important;min-width:0!important;border:0!important;align-self:stretch!important;}
.tc-story{min-height:0!important;padding:0!important;gap:0!important;}
.tc-story-copy,.tc-map,.tc-story-bottom{display:none!important;}
.tc-story-brand{gap:.875rem!important;}
.tc-story-brand img{height:1.5rem!important;}
.tc-story-brand div{padding-left:.875rem!important;}
.tc-story-brand b{font-size:.6875rem!important;}
.tc-story-brand small{font-size:.4375rem!important;letter-spacing:.12em!important;}
.login-form{width:100%!important;max-width:none!important;min-width:0!important;margin:auto 0!important;padding:1.25rem!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 22px 40px -28px,rgba(0,0,0,.1) 0 12px 28px -18px!important;box-sizing:border-box!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;--tc-micro-size:.4375rem;--tc-micro-mb:1rem;--tc-title-size:1.5rem;--tc-title-lh:1.25;--tc-sub-size:.75rem;--tc-sub-mt:.5rem;--tc-sub-mb:1.25rem;--tc-micro-label:"YOUR CONTENT, CONNECTED.";}

/* -- formSideHtml 的共享组件样式在 v4 移动端不会被注入（Casdoor v4 移动端完全不渲染 side-image），此处补齐 -- */
.login-logo-box,.panel-logo{display:none!important;}
.login-form::before{content:var(--tc-micro-label,"YOUR IDENTITY, CONNECTED.");order:-3;display:block;width:100%;margin-bottom:var(--tc-micro-mb,1.5rem);font-size:var(--tc-micro-size,.5rem);letter-spacing:.14em;color:#64748D;text-align:left;}
.login-form::after{content:"欢迎回来";order:-2;display:block;width:100%;font-size:var(--tc-title-size,2rem);font-weight:300;line-height:var(--tc-title-lh,1.2);letter-spacing:-.02em;color:#061B31;text-align:left;}
.login-form>div::before{content:"请登录您的账号以继续";display:block;margin:var(--tc-sub-mt,.625rem) 0 var(--tc-sub-mb,1.5rem);font-size:var(--tc-sub-size,.75rem);line-height:1.6;color:#64748D;text-align:left;}
.provider-img{width:22px!important;height:22px!important;margin:0!important;border-radius:0!important;content:url("https://door.infra.timecho.com/cdn/social_lark.png");object-fit:contain;}

.login-form form{width:100%!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}$mob$
 WHERE owner = 'admin' AND name = 'directus';

-- forge  css=10912  mobile=11369
UPDATE application SET
  form_css        = $css$/* ===== door 登录页 · 桌面版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

/* -- 1. 登录页范围内强制浅色（v4 可能被判为 dark 主题）-- */
html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;background:#fff!important;}

/* -- 2. 页面骨架 -- */
.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:64px 13px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:24px!important;height:24px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:24px 24px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;flex:1!important;display:flex!important;align-items:stretch!important;justify-content:center!important;width:100%!important;position:relative!important;}
.login-content>div{max-width:76rem!important;width:100%!important;margin:0!important;}
.login-panel{margin:0 auto!important;padding:clamp(1.5rem,4vw,3.5rem) clamp(1.5rem,4.5vw,4rem)!important;box-sizing:border-box!important;width:100%!important;max-width:76rem!important;min-height:100vh!important;display:grid!important;grid-template-columns:minmax(0,1.25fr) minmax(0,1fr)!important;gap:clamp(2rem,6vw,6rem)!important;align-items:center!important;border:0!important;border-radius:0!important;background:transparent!important;box-shadow:none!important;overflow:visible!important;}
.side-image{display:block!important;width:500px!important;max-width:100%!important;min-width:0!important;border:0!important;align-self:center!important;}
.login-form{width:100%!important;max-width:26.25rem!important;min-width:0!important;justify-self:center!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;padding:clamp(1.5rem,3vw,2.5rem)!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 30px 45px -30px,rgba(0,0,0,.1) 0 18px 36px -18px!important;box-sizing:border-box!important;--tc-micro-size:.5rem;--tc-micro-mb:1.5rem;--tc-title-size:2rem;--tc-title-lh:1.2;--tc-sub-size:.75rem;--tc-sub-mt:.625rem;--tc-sub-mb:1.5rem;--tc-micro-label:"YOUR CRAFT, CONNECTED.";}

/* -- 3. 表单卡片内部 -- */
.login-form form{width:20rem!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}

/* -- 4. 窄屏回退（与 v3 桌面版一致）-- */
@media (max-width:900px){.login-panel{grid-template-columns:minmax(0,1fr)!important;gap:0!important;padding:1.5rem 1.25rem!important;}.side-image{display:none!important;}.login-form{justify-self:center!important;}}
@media (max-width:700px){.login-form{max-width:100%!important;padding:1.5rem!important;}}/* v4 token 修正：shadcn 的 --primary 不是品牌蓝，且 --primary-foreground 是深色 */
.login-form .login-button{background:#495AD4!important;color:#fff!important;border:0!important;box-shadow:none!important;}
.login-form .login-button:hover{background:#3a49bd!important;}
.login-form .login-button *{color:#fff!important;}
.login-form [role="checkbox"]{width:16px!important;height:16px!important;border:0!important;border-radius:3px!important;background:#495AD4!important;color:#fff!important;box-shadow:none!important;}
.login-form [role="checkbox"][data-state="unchecked"]{background:#fff!important;border:1px solid #d5dbe6!important;}
.login-form [role="checkbox"] svg{width:11px!important;height:11px!important;stroke:#fff!important;stroke-width:3.5!important;color:#fff!important;fill:none!important;}
$css$,
  form_css_mobile = $mob$/* ===== door 登录页 · 移动端版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;flex:1 1 auto!important;display:flex!important;background:#fff!important;width:100%!important;min-width:0!important;max-width:100%!important;}

.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:20px 16px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:22px!important;height:22px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:22px 22px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;width:100%!important;min-width:0!important;min-height:100vh!important;display:flex!important;flex-direction:column!important;flex:1!important;box-sizing:border-box!important;overflow-x:hidden!important;}
.login-content>div{max-width:none!important;width:100%!important;margin:0!important;display:flex!important;flex-direction:column!important;flex:1 1 auto!important;min-width:0!important;}
.login-content::after{content:"© 2026 天谋科技 · Timecho";display:block;padding:.25rem 1rem 1.25rem;text-align:center;font-size:.625rem;letter-spacing:.06em;color:#64748D;}
.login-panel{flex:1 1 auto!important;display:flex!important;flex-direction:column!important;gap:1.25rem!important;width:100%!important;max-width:none!important;min-height:0!important;margin:0!important;padding:1.25rem 1rem 0!important;background:#fff!important;border:0!important;border-radius:0!important;box-shadow:none!important;overflow:visible!important;box-sizing:border-box!important;}
.side-image{display:block!important;width:100%!important;min-width:0!important;border:0!important;align-self:stretch!important;}
.tc-story{min-height:0!important;padding:0!important;gap:0!important;}
.tc-story-copy,.tc-map,.tc-story-bottom{display:none!important;}
.tc-story-brand{gap:.875rem!important;}
.tc-story-brand img{height:1.5rem!important;}
.tc-story-brand div{padding-left:.875rem!important;}
.tc-story-brand b{font-size:.6875rem!important;}
.tc-story-brand small{font-size:.4375rem!important;letter-spacing:.12em!important;}
.login-form{width:100%!important;max-width:none!important;min-width:0!important;margin:auto 0!important;padding:1.25rem!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 22px 40px -28px,rgba(0,0,0,.1) 0 12px 28px -18px!important;box-sizing:border-box!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;--tc-micro-size:.4375rem;--tc-micro-mb:1rem;--tc-title-size:1.5rem;--tc-title-lh:1.25;--tc-sub-size:.75rem;--tc-sub-mt:.5rem;--tc-sub-mb:1.25rem;--tc-micro-label:"YOUR CRAFT, CONNECTED.";}

/* -- formSideHtml 的共享组件样式在 v4 移动端不会被注入（Casdoor v4 移动端完全不渲染 side-image），此处补齐 -- */
.login-logo-box,.panel-logo{display:none!important;}
.login-form::before{content:var(--tc-micro-label,"YOUR IDENTITY, CONNECTED.");order:-3;display:block;width:100%;margin-bottom:var(--tc-micro-mb,1.5rem);font-size:var(--tc-micro-size,.5rem);letter-spacing:.14em;color:#64748D;text-align:left;}
.login-form::after{content:"欢迎回来";order:-2;display:block;width:100%;font-size:var(--tc-title-size,2rem);font-weight:300;line-height:var(--tc-title-lh,1.2);letter-spacing:-.02em;color:#061B31;text-align:left;}
.login-form>div::before{content:"请登录您的账号以继续";display:block;margin:var(--tc-sub-mt,.625rem) 0 var(--tc-sub-mb,1.5rem);font-size:var(--tc-sub-size,.75rem);line-height:1.6;color:#64748D;text-align:left;}
.provider-img{width:22px!important;height:22px!important;margin:0!important;border-radius:0!important;content:url("https://door.infra.timecho.com/cdn/social_lark.png");object-fit:contain;}

.login-form form{width:100%!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}$mob$
 WHERE owner = 'admin' AND name = 'forge';

-- hao123  css=10916  mobile=11373
UPDATE application SET
  form_css        = $css$/* ===== door 登录页 · 桌面版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

/* -- 1. 登录页范围内强制浅色（v4 可能被判为 dark 主题）-- */
html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;background:#fff!important;}

/* -- 2. 页面骨架 -- */
.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:64px 13px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:24px!important;height:24px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:24px 24px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;flex:1!important;display:flex!important;align-items:stretch!important;justify-content:center!important;width:100%!important;position:relative!important;}
.login-content>div{max-width:76rem!important;width:100%!important;margin:0!important;}
.login-panel{margin:0 auto!important;padding:clamp(1.5rem,4vw,3.5rem) clamp(1.5rem,4.5vw,4rem)!important;box-sizing:border-box!important;width:100%!important;max-width:76rem!important;min-height:100vh!important;display:grid!important;grid-template-columns:minmax(0,1.25fr) minmax(0,1fr)!important;gap:clamp(2rem,6vw,6rem)!important;align-items:center!important;border:0!important;border-radius:0!important;background:transparent!important;box-shadow:none!important;overflow:visible!important;}
.side-image{display:block!important;width:500px!important;max-width:100%!important;min-width:0!important;border:0!important;align-self:center!important;}
.login-form{width:100%!important;max-width:26.25rem!important;min-width:0!important;justify-self:center!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;padding:clamp(1.5rem,3vw,2.5rem)!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 30px 45px -30px,rgba(0,0,0,.1) 0 18px 36px -18px!important;box-sizing:border-box!important;--tc-micro-size:.5rem;--tc-micro-mb:1.5rem;--tc-title-size:2rem;--tc-title-lh:1.2;--tc-sub-size:.75rem;--tc-sub-mt:.625rem;--tc-sub-mb:1.5rem;--tc-micro-label:"YOUR WORKSPACE, CONNECTED.";}

/* -- 3. 表单卡片内部 -- */
.login-form form{width:20rem!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}

/* -- 4. 窄屏回退（与 v3 桌面版一致）-- */
@media (max-width:900px){.login-panel{grid-template-columns:minmax(0,1fr)!important;gap:0!important;padding:1.5rem 1.25rem!important;}.side-image{display:none!important;}.login-form{justify-self:center!important;}}
@media (max-width:700px){.login-form{max-width:100%!important;padding:1.5rem!important;}}/* v4 token 修正：shadcn 的 --primary 不是品牌蓝，且 --primary-foreground 是深色 */
.login-form .login-button{background:#495AD4!important;color:#fff!important;border:0!important;box-shadow:none!important;}
.login-form .login-button:hover{background:#3a49bd!important;}
.login-form .login-button *{color:#fff!important;}
.login-form [role="checkbox"]{width:16px!important;height:16px!important;border:0!important;border-radius:3px!important;background:#495AD4!important;color:#fff!important;box-shadow:none!important;}
.login-form [role="checkbox"][data-state="unchecked"]{background:#fff!important;border:1px solid #d5dbe6!important;}
.login-form [role="checkbox"] svg{width:11px!important;height:11px!important;stroke:#fff!important;stroke-width:3.5!important;color:#fff!important;fill:none!important;}
$css$,
  form_css_mobile = $mob$/* ===== door 登录页 · 移动端版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;flex:1 1 auto!important;display:flex!important;background:#fff!important;width:100%!important;min-width:0!important;max-width:100%!important;}

.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:20px 16px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:22px!important;height:22px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:22px 22px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;width:100%!important;min-width:0!important;min-height:100vh!important;display:flex!important;flex-direction:column!important;flex:1!important;box-sizing:border-box!important;overflow-x:hidden!important;}
.login-content>div{max-width:none!important;width:100%!important;margin:0!important;display:flex!important;flex-direction:column!important;flex:1 1 auto!important;min-width:0!important;}
.login-content::after{content:"© 2026 天谋科技 · Timecho";display:block;padding:.25rem 1rem 1.25rem;text-align:center;font-size:.625rem;letter-spacing:.06em;color:#64748D;}
.login-panel{flex:1 1 auto!important;display:flex!important;flex-direction:column!important;gap:1.25rem!important;width:100%!important;max-width:none!important;min-height:0!important;margin:0!important;padding:1.25rem 1rem 0!important;background:#fff!important;border:0!important;border-radius:0!important;box-shadow:none!important;overflow:visible!important;box-sizing:border-box!important;}
.side-image{display:block!important;width:100%!important;min-width:0!important;border:0!important;align-self:stretch!important;}
.tc-story{min-height:0!important;padding:0!important;gap:0!important;}
.tc-story-copy,.tc-map,.tc-story-bottom{display:none!important;}
.tc-story-brand{gap:.875rem!important;}
.tc-story-brand img{height:1.5rem!important;}
.tc-story-brand div{padding-left:.875rem!important;}
.tc-story-brand b{font-size:.6875rem!important;}
.tc-story-brand small{font-size:.4375rem!important;letter-spacing:.12em!important;}
.login-form{width:100%!important;max-width:none!important;min-width:0!important;margin:auto 0!important;padding:1.25rem!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 22px 40px -28px,rgba(0,0,0,.1) 0 12px 28px -18px!important;box-sizing:border-box!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;--tc-micro-size:.4375rem;--tc-micro-mb:1rem;--tc-title-size:1.5rem;--tc-title-lh:1.25;--tc-sub-size:.75rem;--tc-sub-mt:.5rem;--tc-sub-mb:1.25rem;--tc-micro-label:"YOUR WORKSPACE, CONNECTED.";}

/* -- formSideHtml 的共享组件样式在 v4 移动端不会被注入（Casdoor v4 移动端完全不渲染 side-image），此处补齐 -- */
.login-logo-box,.panel-logo{display:none!important;}
.login-form::before{content:var(--tc-micro-label,"YOUR IDENTITY, CONNECTED.");order:-3;display:block;width:100%;margin-bottom:var(--tc-micro-mb,1.5rem);font-size:var(--tc-micro-size,.5rem);letter-spacing:.14em;color:#64748D;text-align:left;}
.login-form::after{content:"欢迎回来";order:-2;display:block;width:100%;font-size:var(--tc-title-size,2rem);font-weight:300;line-height:var(--tc-title-lh,1.2);letter-spacing:-.02em;color:#061B31;text-align:left;}
.login-form>div::before{content:"请登录您的账号以继续";display:block;margin:var(--tc-sub-mt,.625rem) 0 var(--tc-sub-mb,1.5rem);font-size:var(--tc-sub-size,.75rem);line-height:1.6;color:#64748D;text-align:left;}
.provider-img{width:22px!important;height:22px!important;margin:0!important;border-radius:0!important;content:url("https://door.infra.timecho.com/cdn/social_lark.png");object-fit:contain;}

.login-form form{width:100%!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}$mob$
 WHERE owner = 'admin' AND name = 'hao123';

-- image-playground  css=10918  mobile=11375
UPDATE application SET
  form_css        = $css$/* ===== door 登录页 · 桌面版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

/* -- 1. 登录页范围内强制浅色（v4 可能被判为 dark 主题）-- */
html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;background:#fff!important;}

/* -- 2. 页面骨架 -- */
.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:64px 13px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:24px!important;height:24px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:24px 24px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;flex:1!important;display:flex!important;align-items:stretch!important;justify-content:center!important;width:100%!important;position:relative!important;}
.login-content>div{max-width:76rem!important;width:100%!important;margin:0!important;}
.login-panel{margin:0 auto!important;padding:clamp(1.5rem,4vw,3.5rem) clamp(1.5rem,4.5vw,4rem)!important;box-sizing:border-box!important;width:100%!important;max-width:76rem!important;min-height:100vh!important;display:grid!important;grid-template-columns:minmax(0,1.25fr) minmax(0,1fr)!important;gap:clamp(2rem,6vw,6rem)!important;align-items:center!important;border:0!important;border-radius:0!important;background:transparent!important;box-shadow:none!important;overflow:visible!important;}
.side-image{display:block!important;width:500px!important;max-width:100%!important;min-width:0!important;border:0!important;align-self:center!important;}
.login-form{width:100%!important;max-width:26.25rem!important;min-width:0!important;justify-self:center!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;padding:clamp(1.5rem,3vw,2.5rem)!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 30px 45px -30px,rgba(0,0,0,.1) 0 18px 36px -18px!important;box-sizing:border-box!important;--tc-micro-size:.5rem;--tc-micro-mb:1.5rem;--tc-title-size:2rem;--tc-title-lh:1.2;--tc-sub-size:.75rem;--tc-sub-mt:.625rem;--tc-sub-mb:1.5rem;--tc-micro-label:"YOUR IMAGINATION, CONNECTED.";}

/* -- 3. 表单卡片内部 -- */
.login-form form{width:20rem!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}

/* -- 4. 窄屏回退（与 v3 桌面版一致）-- */
@media (max-width:900px){.login-panel{grid-template-columns:minmax(0,1fr)!important;gap:0!important;padding:1.5rem 1.25rem!important;}.side-image{display:none!important;}.login-form{justify-self:center!important;}}
@media (max-width:700px){.login-form{max-width:100%!important;padding:1.5rem!important;}}/* v4 token 修正：shadcn 的 --primary 不是品牌蓝，且 --primary-foreground 是深色 */
.login-form .login-button{background:#495AD4!important;color:#fff!important;border:0!important;box-shadow:none!important;}
.login-form .login-button:hover{background:#3a49bd!important;}
.login-form .login-button *{color:#fff!important;}
.login-form [role="checkbox"]{width:16px!important;height:16px!important;border:0!important;border-radius:3px!important;background:#495AD4!important;color:#fff!important;box-shadow:none!important;}
.login-form [role="checkbox"][data-state="unchecked"]{background:#fff!important;border:1px solid #d5dbe6!important;}
.login-form [role="checkbox"] svg{width:11px!important;height:11px!important;stroke:#fff!important;stroke-width:3.5!important;color:#fff!important;fill:none!important;}
$css$,
  form_css_mobile = $mob$/* ===== door 登录页 · 移动端版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;flex:1 1 auto!important;display:flex!important;background:#fff!important;width:100%!important;min-width:0!important;max-width:100%!important;}

.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:20px 16px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:22px!important;height:22px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:22px 22px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;width:100%!important;min-width:0!important;min-height:100vh!important;display:flex!important;flex-direction:column!important;flex:1!important;box-sizing:border-box!important;overflow-x:hidden!important;}
.login-content>div{max-width:none!important;width:100%!important;margin:0!important;display:flex!important;flex-direction:column!important;flex:1 1 auto!important;min-width:0!important;}
.login-content::after{content:"© 2026 天谋科技 · Timecho";display:block;padding:.25rem 1rem 1.25rem;text-align:center;font-size:.625rem;letter-spacing:.06em;color:#64748D;}
.login-panel{flex:1 1 auto!important;display:flex!important;flex-direction:column!important;gap:1.25rem!important;width:100%!important;max-width:none!important;min-height:0!important;margin:0!important;padding:1.25rem 1rem 0!important;background:#fff!important;border:0!important;border-radius:0!important;box-shadow:none!important;overflow:visible!important;box-sizing:border-box!important;}
.side-image{display:block!important;width:100%!important;min-width:0!important;border:0!important;align-self:stretch!important;}
.tc-story{min-height:0!important;padding:0!important;gap:0!important;}
.tc-story-copy,.tc-map,.tc-story-bottom{display:none!important;}
.tc-story-brand{gap:.875rem!important;}
.tc-story-brand img{height:1.5rem!important;}
.tc-story-brand div{padding-left:.875rem!important;}
.tc-story-brand b{font-size:.6875rem!important;}
.tc-story-brand small{font-size:.4375rem!important;letter-spacing:.12em!important;}
.login-form{width:100%!important;max-width:none!important;min-width:0!important;margin:auto 0!important;padding:1.25rem!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 22px 40px -28px,rgba(0,0,0,.1) 0 12px 28px -18px!important;box-sizing:border-box!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;--tc-micro-size:.4375rem;--tc-micro-mb:1rem;--tc-title-size:1.5rem;--tc-title-lh:1.25;--tc-sub-size:.75rem;--tc-sub-mt:.5rem;--tc-sub-mb:1.25rem;--tc-micro-label:"YOUR IMAGINATION, CONNECTED.";}

/* -- formSideHtml 的共享组件样式在 v4 移动端不会被注入（Casdoor v4 移动端完全不渲染 side-image），此处补齐 -- */
.login-logo-box,.panel-logo{display:none!important;}
.login-form::before{content:var(--tc-micro-label,"YOUR IDENTITY, CONNECTED.");order:-3;display:block;width:100%;margin-bottom:var(--tc-micro-mb,1.5rem);font-size:var(--tc-micro-size,.5rem);letter-spacing:.14em;color:#64748D;text-align:left;}
.login-form::after{content:"欢迎回来";order:-2;display:block;width:100%;font-size:var(--tc-title-size,2rem);font-weight:300;line-height:var(--tc-title-lh,1.2);letter-spacing:-.02em;color:#061B31;text-align:left;}
.login-form>div::before{content:"请登录您的账号以继续";display:block;margin:var(--tc-sub-mt,.625rem) 0 var(--tc-sub-mb,1.5rem);font-size:var(--tc-sub-size,.75rem);line-height:1.6;color:#64748D;text-align:left;}
.provider-img{width:22px!important;height:22px!important;margin:0!important;border-radius:0!important;content:url("https://door.infra.timecho.com/cdn/social_lark.png");object-fit:contain;}

.login-form form{width:100%!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}$mob$
 WHERE owner = 'admin' AND name = 'image-playground';

-- ops-console  css=10914  mobile=11371
UPDATE application SET
  form_css        = $css$/* ===== door 登录页 · 桌面版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

/* -- 1. 登录页范围内强制浅色（v4 可能被判为 dark 主题）-- */
html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;background:#fff!important;}

/* -- 2. 页面骨架 -- */
.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:64px 13px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:24px!important;height:24px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:24px 24px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;flex:1!important;display:flex!important;align-items:stretch!important;justify-content:center!important;width:100%!important;position:relative!important;}
.login-content>div{max-width:76rem!important;width:100%!important;margin:0!important;}
.login-panel{margin:0 auto!important;padding:clamp(1.5rem,4vw,3.5rem) clamp(1.5rem,4.5vw,4rem)!important;box-sizing:border-box!important;width:100%!important;max-width:76rem!important;min-height:100vh!important;display:grid!important;grid-template-columns:minmax(0,1.25fr) minmax(0,1fr)!important;gap:clamp(2rem,6vw,6rem)!important;align-items:center!important;border:0!important;border-radius:0!important;background:transparent!important;box-shadow:none!important;overflow:visible!important;}
.side-image{display:block!important;width:500px!important;max-width:100%!important;min-width:0!important;border:0!important;align-self:center!important;}
.login-form{width:100%!important;max-width:26.25rem!important;min-width:0!important;justify-self:center!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;padding:clamp(1.5rem,3vw,2.5rem)!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 30px 45px -30px,rgba(0,0,0,.1) 0 18px 36px -18px!important;box-sizing:border-box!important;--tc-micro-size:.5rem;--tc-micro-mb:1.5rem;--tc-title-size:2rem;--tc-title-lh:1.2;--tc-sub-size:.75rem;--tc-sub-mt:.625rem;--tc-sub-mb:1.5rem;--tc-micro-label:"YOUR CONSOLE, CONNECTED.";}

/* -- 3. 表单卡片内部 -- */
.login-form form{width:20rem!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}

/* -- 4. 窄屏回退（与 v3 桌面版一致）-- */
@media (max-width:900px){.login-panel{grid-template-columns:minmax(0,1fr)!important;gap:0!important;padding:1.5rem 1.25rem!important;}.side-image{display:none!important;}.login-form{justify-self:center!important;}}
@media (max-width:700px){.login-form{max-width:100%!important;padding:1.5rem!important;}}/* v4 token 修正：shadcn 的 --primary 不是品牌蓝，且 --primary-foreground 是深色 */
.login-form .login-button{background:#495AD4!important;color:#fff!important;border:0!important;box-shadow:none!important;}
.login-form .login-button:hover{background:#3a49bd!important;}
.login-form .login-button *{color:#fff!important;}
.login-form [role="checkbox"]{width:16px!important;height:16px!important;border:0!important;border-radius:3px!important;background:#495AD4!important;color:#fff!important;box-shadow:none!important;}
.login-form [role="checkbox"][data-state="unchecked"]{background:#fff!important;border:1px solid #d5dbe6!important;}
.login-form [role="checkbox"] svg{width:11px!important;height:11px!important;stroke:#fff!important;stroke-width:3.5!important;color:#fff!important;fill:none!important;}
$css$,
  form_css_mobile = $mob$/* ===== door 登录页 · 移动端版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;flex:1 1 auto!important;display:flex!important;background:#fff!important;width:100%!important;min-width:0!important;max-width:100%!important;}

.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:20px 16px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:22px!important;height:22px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:22px 22px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;width:100%!important;min-width:0!important;min-height:100vh!important;display:flex!important;flex-direction:column!important;flex:1!important;box-sizing:border-box!important;overflow-x:hidden!important;}
.login-content>div{max-width:none!important;width:100%!important;margin:0!important;display:flex!important;flex-direction:column!important;flex:1 1 auto!important;min-width:0!important;}
.login-content::after{content:"© 2026 天谋科技 · Timecho";display:block;padding:.25rem 1rem 1.25rem;text-align:center;font-size:.625rem;letter-spacing:.06em;color:#64748D;}
.login-panel{flex:1 1 auto!important;display:flex!important;flex-direction:column!important;gap:1.25rem!important;width:100%!important;max-width:none!important;min-height:0!important;margin:0!important;padding:1.25rem 1rem 0!important;background:#fff!important;border:0!important;border-radius:0!important;box-shadow:none!important;overflow:visible!important;box-sizing:border-box!important;}
.side-image{display:block!important;width:100%!important;min-width:0!important;border:0!important;align-self:stretch!important;}
.tc-story{min-height:0!important;padding:0!important;gap:0!important;}
.tc-story-copy,.tc-map,.tc-story-bottom{display:none!important;}
.tc-story-brand{gap:.875rem!important;}
.tc-story-brand img{height:1.5rem!important;}
.tc-story-brand div{padding-left:.875rem!important;}
.tc-story-brand b{font-size:.6875rem!important;}
.tc-story-brand small{font-size:.4375rem!important;letter-spacing:.12em!important;}
.login-form{width:100%!important;max-width:none!important;min-width:0!important;margin:auto 0!important;padding:1.25rem!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 22px 40px -28px,rgba(0,0,0,.1) 0 12px 28px -18px!important;box-sizing:border-box!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;--tc-micro-size:.4375rem;--tc-micro-mb:1rem;--tc-title-size:1.5rem;--tc-title-lh:1.25;--tc-sub-size:.75rem;--tc-sub-mt:.5rem;--tc-sub-mb:1.25rem;--tc-micro-label:"YOUR CONSOLE, CONNECTED.";}

/* -- formSideHtml 的共享组件样式在 v4 移动端不会被注入（Casdoor v4 移动端完全不渲染 side-image），此处补齐 -- */
.login-logo-box,.panel-logo{display:none!important;}
.login-form::before{content:var(--tc-micro-label,"YOUR IDENTITY, CONNECTED.");order:-3;display:block;width:100%;margin-bottom:var(--tc-micro-mb,1.5rem);font-size:var(--tc-micro-size,.5rem);letter-spacing:.14em;color:#64748D;text-align:left;}
.login-form::after{content:"欢迎回来";order:-2;display:block;width:100%;font-size:var(--tc-title-size,2rem);font-weight:300;line-height:var(--tc-title-lh,1.2);letter-spacing:-.02em;color:#061B31;text-align:left;}
.login-form>div::before{content:"请登录您的账号以继续";display:block;margin:var(--tc-sub-mt,.625rem) 0 var(--tc-sub-mb,1.5rem);font-size:var(--tc-sub-size,.75rem);line-height:1.6;color:#64748D;text-align:left;}
.provider-img{width:22px!important;height:22px!important;margin:0!important;border-radius:0!important;content:url("https://door.infra.timecho.com/cdn/social_lark.png");object-fit:contain;}

.login-form form{width:100%!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}$mob$
 WHERE owner = 'admin' AND name = 'ops-console';

-- plm  css=10916  mobile=11373
UPDATE application SET
  form_css        = $css$/* ===== door 登录页 · 桌面版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

/* -- 1. 登录页范围内强制浅色（v4 可能被判为 dark 主题）-- */
html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;background:#fff!important;}

/* -- 2. 页面骨架 -- */
.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:64px 13px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:24px!important;height:24px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:24px 24px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;flex:1!important;display:flex!important;align-items:stretch!important;justify-content:center!important;width:100%!important;position:relative!important;}
.login-content>div{max-width:76rem!important;width:100%!important;margin:0!important;}
.login-panel{margin:0 auto!important;padding:clamp(1.5rem,4vw,3.5rem) clamp(1.5rem,4.5vw,4rem)!important;box-sizing:border-box!important;width:100%!important;max-width:76rem!important;min-height:100vh!important;display:grid!important;grid-template-columns:minmax(0,1.25fr) minmax(0,1fr)!important;gap:clamp(2rem,6vw,6rem)!important;align-items:center!important;border:0!important;border-radius:0!important;background:transparent!important;box-shadow:none!important;overflow:visible!important;}
.side-image{display:block!important;width:500px!important;max-width:100%!important;min-width:0!important;border:0!important;align-self:center!important;}
.login-form{width:100%!important;max-width:26.25rem!important;min-width:0!important;justify-self:center!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;padding:clamp(1.5rem,3vw,2.5rem)!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 30px 45px -30px,rgba(0,0,0,.1) 0 18px 36px -18px!important;box-sizing:border-box!important;--tc-micro-size:.5rem;--tc-micro-mb:1.5rem;--tc-title-size:2rem;--tc-title-lh:1.2;--tc-sub-size:.75rem;--tc-sub-mt:.625rem;--tc-sub-mb:1.5rem;--tc-micro-label:"YOUR LIFECYCLE, CONNECTED.";}

/* -- 3. 表单卡片内部 -- */
.login-form form{width:20rem!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}

/* -- 4. 窄屏回退（与 v3 桌面版一致）-- */
@media (max-width:900px){.login-panel{grid-template-columns:minmax(0,1fr)!important;gap:0!important;padding:1.5rem 1.25rem!important;}.side-image{display:none!important;}.login-form{justify-self:center!important;}}
@media (max-width:700px){.login-form{max-width:100%!important;padding:1.5rem!important;}}/* v4 token 修正：shadcn 的 --primary 不是品牌蓝，且 --primary-foreground 是深色 */
.login-form .login-button{background:#495AD4!important;color:#fff!important;border:0!important;box-shadow:none!important;}
.login-form .login-button:hover{background:#3a49bd!important;}
.login-form .login-button *{color:#fff!important;}
.login-form [role="checkbox"]{width:16px!important;height:16px!important;border:0!important;border-radius:3px!important;background:#495AD4!important;color:#fff!important;box-shadow:none!important;}
.login-form [role="checkbox"][data-state="unchecked"]{background:#fff!important;border:1px solid #d5dbe6!important;}
.login-form [role="checkbox"] svg{width:11px!important;height:11px!important;stroke:#fff!important;stroke-width:3.5!important;color:#fff!important;fill:none!important;}
$css$,
  form_css_mobile = $mob$/* ===== door 登录页 · 移动端版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;flex:1 1 auto!important;display:flex!important;background:#fff!important;width:100%!important;min-width:0!important;max-width:100%!important;}

.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:20px 16px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:22px!important;height:22px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:22px 22px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;width:100%!important;min-width:0!important;min-height:100vh!important;display:flex!important;flex-direction:column!important;flex:1!important;box-sizing:border-box!important;overflow-x:hidden!important;}
.login-content>div{max-width:none!important;width:100%!important;margin:0!important;display:flex!important;flex-direction:column!important;flex:1 1 auto!important;min-width:0!important;}
.login-content::after{content:"© 2026 天谋科技 · Timecho";display:block;padding:.25rem 1rem 1.25rem;text-align:center;font-size:.625rem;letter-spacing:.06em;color:#64748D;}
.login-panel{flex:1 1 auto!important;display:flex!important;flex-direction:column!important;gap:1.25rem!important;width:100%!important;max-width:none!important;min-height:0!important;margin:0!important;padding:1.25rem 1rem 0!important;background:#fff!important;border:0!important;border-radius:0!important;box-shadow:none!important;overflow:visible!important;box-sizing:border-box!important;}
.side-image{display:block!important;width:100%!important;min-width:0!important;border:0!important;align-self:stretch!important;}
.tc-story{min-height:0!important;padding:0!important;gap:0!important;}
.tc-story-copy,.tc-map,.tc-story-bottom{display:none!important;}
.tc-story-brand{gap:.875rem!important;}
.tc-story-brand img{height:1.5rem!important;}
.tc-story-brand div{padding-left:.875rem!important;}
.tc-story-brand b{font-size:.6875rem!important;}
.tc-story-brand small{font-size:.4375rem!important;letter-spacing:.12em!important;}
.login-form{width:100%!important;max-width:none!important;min-width:0!important;margin:auto 0!important;padding:1.25rem!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 22px 40px -28px,rgba(0,0,0,.1) 0 12px 28px -18px!important;box-sizing:border-box!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;--tc-micro-size:.4375rem;--tc-micro-mb:1rem;--tc-title-size:1.5rem;--tc-title-lh:1.25;--tc-sub-size:.75rem;--tc-sub-mt:.5rem;--tc-sub-mb:1.25rem;--tc-micro-label:"YOUR LIFECYCLE, CONNECTED.";}

/* -- formSideHtml 的共享组件样式在 v4 移动端不会被注入（Casdoor v4 移动端完全不渲染 side-image），此处补齐 -- */
.login-logo-box,.panel-logo{display:none!important;}
.login-form::before{content:var(--tc-micro-label,"YOUR IDENTITY, CONNECTED.");order:-3;display:block;width:100%;margin-bottom:var(--tc-micro-mb,1.5rem);font-size:var(--tc-micro-size,.5rem);letter-spacing:.14em;color:#64748D;text-align:left;}
.login-form::after{content:"欢迎回来";order:-2;display:block;width:100%;font-size:var(--tc-title-size,2rem);font-weight:300;line-height:var(--tc-title-lh,1.2);letter-spacing:-.02em;color:#061B31;text-align:left;}
.login-form>div::before{content:"请登录您的账号以继续";display:block;margin:var(--tc-sub-mt,.625rem) 0 var(--tc-sub-mb,1.5rem);font-size:var(--tc-sub-size,.75rem);line-height:1.6;color:#64748D;text-align:left;}
.provider-img{width:22px!important;height:22px!important;margin:0!important;border-radius:0!important;content:url("https://door.infra.timecho.com/cdn/social_lark.png");object-fit:contain;}

.login-form form{width:100%!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}$mob$
 WHERE owner = 'admin' AND name = 'plm';

-- POC  css=10870  mobile=11327
UPDATE application SET
  form_css        = $css$/* ===== door 登录页 · 桌面版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

/* -- 1. 登录页范围内强制浅色（v4 可能被判为 dark 主题）-- */
html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;background:#fff!important;}

/* -- 2. 页面骨架 -- */
.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:64px 13px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:24px!important;height:24px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:24px 24px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;flex:1!important;display:flex!important;align-items:stretch!important;justify-content:center!important;width:100%!important;position:relative!important;}
.login-content>div{max-width:76rem!important;width:100%!important;margin:0!important;}
.login-panel{margin:0 auto!important;padding:clamp(1.5rem,4vw,3.5rem) clamp(1.5rem,4.5vw,4rem)!important;box-sizing:border-box!important;width:100%!important;max-width:76rem!important;min-height:100vh!important;display:grid!important;grid-template-columns:minmax(0,1.25fr) minmax(0,1fr)!important;gap:clamp(2rem,6vw,6rem)!important;align-items:center!important;border:0!important;border-radius:0!important;background:transparent!important;box-shadow:none!important;overflow:visible!important;}
.side-image{display:block!important;width:500px!important;max-width:100%!important;min-width:0!important;border:0!important;align-self:center!important;}
.login-form{width:100%!important;max-width:26.25rem!important;min-width:0!important;justify-self:center!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;padding:clamp(1.5rem,3vw,2.5rem)!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 30px 45px -30px,rgba(0,0,0,.1) 0 18px 36px -18px!important;box-sizing:border-box!important;--tc-micro-size:.5rem;--tc-micro-mb:1.5rem;--tc-title-size:2rem;--tc-title-lh:1.2;--tc-sub-size:.75rem;--tc-sub-mt:.625rem;--tc-sub-mb:1.5rem;}

/* -- 3. 表单卡片内部 -- */
.login-form form{width:20rem!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}

/* -- 4. 窄屏回退（与 v3 桌面版一致）-- */
@media (max-width:900px){.login-panel{grid-template-columns:minmax(0,1fr)!important;gap:0!important;padding:1.5rem 1.25rem!important;}.side-image{display:none!important;}.login-form{justify-self:center!important;}}
@media (max-width:700px){.login-form{max-width:100%!important;padding:1.5rem!important;}}/* v4 token 修正：shadcn 的 --primary 不是品牌蓝，且 --primary-foreground 是深色 */
.login-form .login-button{background:#495AD4!important;color:#fff!important;border:0!important;box-shadow:none!important;}
.login-form .login-button:hover{background:#3a49bd!important;}
.login-form .login-button *{color:#fff!important;}
.login-form [role="checkbox"]{width:16px!important;height:16px!important;border:0!important;border-radius:3px!important;background:#495AD4!important;color:#fff!important;box-shadow:none!important;}
.login-form [role="checkbox"][data-state="unchecked"]{background:#fff!important;border:1px solid #d5dbe6!important;}
.login-form [role="checkbox"] svg{width:11px!important;height:11px!important;stroke:#fff!important;stroke-width:3.5!important;color:#fff!important;fill:none!important;}
$css$,
  form_css_mobile = $mob$/* ===== door 登录页 · 移动端版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;flex:1 1 auto!important;display:flex!important;background:#fff!important;width:100%!important;min-width:0!important;max-width:100%!important;}

.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:20px 16px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:22px!important;height:22px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:22px 22px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;width:100%!important;min-width:0!important;min-height:100vh!important;display:flex!important;flex-direction:column!important;flex:1!important;box-sizing:border-box!important;overflow-x:hidden!important;}
.login-content>div{max-width:none!important;width:100%!important;margin:0!important;display:flex!important;flex-direction:column!important;flex:1 1 auto!important;min-width:0!important;}
.login-content::after{content:"© 2026 天谋科技 · Timecho";display:block;padding:.25rem 1rem 1.25rem;text-align:center;font-size:.625rem;letter-spacing:.06em;color:#64748D;}
.login-panel{flex:1 1 auto!important;display:flex!important;flex-direction:column!important;gap:1.25rem!important;width:100%!important;max-width:none!important;min-height:0!important;margin:0!important;padding:1.25rem 1rem 0!important;background:#fff!important;border:0!important;border-radius:0!important;box-shadow:none!important;overflow:visible!important;box-sizing:border-box!important;}
.side-image{display:block!important;width:100%!important;min-width:0!important;border:0!important;align-self:stretch!important;}
.tc-story{min-height:0!important;padding:0!important;gap:0!important;}
.tc-story-copy,.tc-map,.tc-story-bottom{display:none!important;}
.tc-story-brand{gap:.875rem!important;}
.tc-story-brand img{height:1.5rem!important;}
.tc-story-brand div{padding-left:.875rem!important;}
.tc-story-brand b{font-size:.6875rem!important;}
.tc-story-brand small{font-size:.4375rem!important;letter-spacing:.12em!important;}
.login-form{width:100%!important;max-width:none!important;min-width:0!important;margin:auto 0!important;padding:1.25rem!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 22px 40px -28px,rgba(0,0,0,.1) 0 12px 28px -18px!important;box-sizing:border-box!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;--tc-micro-size:.4375rem;--tc-micro-mb:1rem;--tc-title-size:1.5rem;--tc-title-lh:1.25;--tc-sub-size:.75rem;--tc-sub-mt:.5rem;--tc-sub-mb:1.25rem;}

/* -- formSideHtml 的共享组件样式在 v4 移动端不会被注入（Casdoor v4 移动端完全不渲染 side-image），此处补齐 -- */
.login-logo-box,.panel-logo{display:none!important;}
.login-form::before{content:var(--tc-micro-label,"YOUR IDENTITY, CONNECTED.");order:-3;display:block;width:100%;margin-bottom:var(--tc-micro-mb,1.5rem);font-size:var(--tc-micro-size,.5rem);letter-spacing:.14em;color:#64748D;text-align:left;}
.login-form::after{content:"欢迎回来";order:-2;display:block;width:100%;font-size:var(--tc-title-size,2rem);font-weight:300;line-height:var(--tc-title-lh,1.2);letter-spacing:-.02em;color:#061B31;text-align:left;}
.login-form>div::before{content:"请登录您的账号以继续";display:block;margin:var(--tc-sub-mt,.625rem) 0 var(--tc-sub-mb,1.5rem);font-size:var(--tc-sub-size,.75rem);line-height:1.6;color:#64748D;text-align:left;}
.provider-img{width:22px!important;height:22px!important;margin:0!important;border-radius:0!important;content:url("https://door.infra.timecho.com/cdn/social_lark.png");object-fit:contain;}

.login-form form{width:100%!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}$mob$
 WHERE owner = 'admin' AND name = 'POC';

-- sherlock  css=10914  mobile=11371
UPDATE application SET
  form_css        = $css$/* ===== door 登录页 · 桌面版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

/* -- 1. 登录页范围内强制浅色（v4 可能被判为 dark 主题）-- */
html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;background:#fff!important;}

/* -- 2. 页面骨架 -- */
.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:64px 13px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:24px!important;height:24px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:24px 24px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;flex:1!important;display:flex!important;align-items:stretch!important;justify-content:center!important;width:100%!important;position:relative!important;}
.login-content>div{max-width:76rem!important;width:100%!important;margin:0!important;}
.login-panel{margin:0 auto!important;padding:clamp(1.5rem,4vw,3.5rem) clamp(1.5rem,4.5vw,4rem)!important;box-sizing:border-box!important;width:100%!important;max-width:76rem!important;min-height:100vh!important;display:grid!important;grid-template-columns:minmax(0,1.25fr) minmax(0,1fr)!important;gap:clamp(2rem,6vw,6rem)!important;align-items:center!important;border:0!important;border-radius:0!important;background:transparent!important;box-shadow:none!important;overflow:visible!important;}
.side-image{display:block!important;width:500px!important;max-width:100%!important;min-width:0!important;border:0!important;align-self:center!important;}
.login-form{width:100%!important;max-width:26.25rem!important;min-width:0!important;justify-self:center!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;padding:clamp(1.5rem,3vw,2.5rem)!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 30px 45px -30px,rgba(0,0,0,.1) 0 18px 36px -18px!important;box-sizing:border-box!important;--tc-micro-size:.5rem;--tc-micro-mb:1.5rem;--tc-title-size:2rem;--tc-title-lh:1.2;--tc-sub-size:.75rem;--tc-sub-mt:.625rem;--tc-sub-mb:1.5rem;--tc-micro-label:"YOUR ANSWERS, CONNECTED.";}

/* -- 3. 表单卡片内部 -- */
.login-form form{width:20rem!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}

/* -- 4. 窄屏回退（与 v3 桌面版一致）-- */
@media (max-width:900px){.login-panel{grid-template-columns:minmax(0,1fr)!important;gap:0!important;padding:1.5rem 1.25rem!important;}.side-image{display:none!important;}.login-form{justify-self:center!important;}}
@media (max-width:700px){.login-form{max-width:100%!important;padding:1.5rem!important;}}/* v4 token 修正：shadcn 的 --primary 不是品牌蓝，且 --primary-foreground 是深色 */
.login-form .login-button{background:#495AD4!important;color:#fff!important;border:0!important;box-shadow:none!important;}
.login-form .login-button:hover{background:#3a49bd!important;}
.login-form .login-button *{color:#fff!important;}
.login-form [role="checkbox"]{width:16px!important;height:16px!important;border:0!important;border-radius:3px!important;background:#495AD4!important;color:#fff!important;box-shadow:none!important;}
.login-form [role="checkbox"][data-state="unchecked"]{background:#fff!important;border:1px solid #d5dbe6!important;}
.login-form [role="checkbox"] svg{width:11px!important;height:11px!important;stroke:#fff!important;stroke-width:3.5!important;color:#fff!important;fill:none!important;}
$css$,
  form_css_mobile = $mob$/* ===== door 登录页 · 移动端版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;flex:1 1 auto!important;display:flex!important;background:#fff!important;width:100%!important;min-width:0!important;max-width:100%!important;}

.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:20px 16px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:22px!important;height:22px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:22px 22px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;width:100%!important;min-width:0!important;min-height:100vh!important;display:flex!important;flex-direction:column!important;flex:1!important;box-sizing:border-box!important;overflow-x:hidden!important;}
.login-content>div{max-width:none!important;width:100%!important;margin:0!important;display:flex!important;flex-direction:column!important;flex:1 1 auto!important;min-width:0!important;}
.login-content::after{content:"© 2026 天谋科技 · Timecho";display:block;padding:.25rem 1rem 1.25rem;text-align:center;font-size:.625rem;letter-spacing:.06em;color:#64748D;}
.login-panel{flex:1 1 auto!important;display:flex!important;flex-direction:column!important;gap:1.25rem!important;width:100%!important;max-width:none!important;min-height:0!important;margin:0!important;padding:1.25rem 1rem 0!important;background:#fff!important;border:0!important;border-radius:0!important;box-shadow:none!important;overflow:visible!important;box-sizing:border-box!important;}
.side-image{display:block!important;width:100%!important;min-width:0!important;border:0!important;align-self:stretch!important;}
.tc-story{min-height:0!important;padding:0!important;gap:0!important;}
.tc-story-copy,.tc-map,.tc-story-bottom{display:none!important;}
.tc-story-brand{gap:.875rem!important;}
.tc-story-brand img{height:1.5rem!important;}
.tc-story-brand div{padding-left:.875rem!important;}
.tc-story-brand b{font-size:.6875rem!important;}
.tc-story-brand small{font-size:.4375rem!important;letter-spacing:.12em!important;}
.login-form{width:100%!important;max-width:none!important;min-width:0!important;margin:auto 0!important;padding:1.25rem!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 22px 40px -28px,rgba(0,0,0,.1) 0 12px 28px -18px!important;box-sizing:border-box!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;--tc-micro-size:.4375rem;--tc-micro-mb:1rem;--tc-title-size:1.5rem;--tc-title-lh:1.25;--tc-sub-size:.75rem;--tc-sub-mt:.5rem;--tc-sub-mb:1.25rem;--tc-micro-label:"YOUR ANSWERS, CONNECTED.";}

/* -- formSideHtml 的共享组件样式在 v4 移动端不会被注入（Casdoor v4 移动端完全不渲染 side-image），此处补齐 -- */
.login-logo-box,.panel-logo{display:none!important;}
.login-form::before{content:var(--tc-micro-label,"YOUR IDENTITY, CONNECTED.");order:-3;display:block;width:100%;margin-bottom:var(--tc-micro-mb,1.5rem);font-size:var(--tc-micro-size,.5rem);letter-spacing:.14em;color:#64748D;text-align:left;}
.login-form::after{content:"欢迎回来";order:-2;display:block;width:100%;font-size:var(--tc-title-size,2rem);font-weight:300;line-height:var(--tc-title-lh,1.2);letter-spacing:-.02em;color:#061B31;text-align:left;}
.login-form>div::before{content:"请登录您的账号以继续";display:block;margin:var(--tc-sub-mt,.625rem) 0 var(--tc-sub-mb,1.5rem);font-size:var(--tc-sub-size,.75rem);line-height:1.6;color:#64748D;text-align:left;}
.provider-img{width:22px!important;height:22px!important;margin:0!important;border-radius:0!important;content:url("https://door.infra.timecho.com/cdn/social_lark.png");object-fit:contain;}

.login-form form{width:100%!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}$mob$
 WHERE owner = 'admin' AND name = 'sherlock';

-- skills-hub  css=10913  mobile=11370
UPDATE application SET
  form_css        = $css$/* ===== door 登录页 · 桌面版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

/* -- 1. 登录页范围内强制浅色（v4 可能被判为 dark 主题）-- */
html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;background:#fff!important;}

/* -- 2. 页面骨架 -- */
.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:64px 13px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:24px!important;height:24px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:24px 24px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;flex:1!important;display:flex!important;align-items:stretch!important;justify-content:center!important;width:100%!important;position:relative!important;}
.login-content>div{max-width:76rem!important;width:100%!important;margin:0!important;}
.login-panel{margin:0 auto!important;padding:clamp(1.5rem,4vw,3.5rem) clamp(1.5rem,4.5vw,4rem)!important;box-sizing:border-box!important;width:100%!important;max-width:76rem!important;min-height:100vh!important;display:grid!important;grid-template-columns:minmax(0,1.25fr) minmax(0,1fr)!important;gap:clamp(2rem,6vw,6rem)!important;align-items:center!important;border:0!important;border-radius:0!important;background:transparent!important;box-shadow:none!important;overflow:visible!important;}
.side-image{display:block!important;width:500px!important;max-width:100%!important;min-width:0!important;border:0!important;align-self:center!important;}
.login-form{width:100%!important;max-width:26.25rem!important;min-width:0!important;justify-self:center!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;padding:clamp(1.5rem,3vw,2.5rem)!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 30px 45px -30px,rgba(0,0,0,.1) 0 18px 36px -18px!important;box-sizing:border-box!important;--tc-micro-size:.5rem;--tc-micro-mb:1.5rem;--tc-title-size:2rem;--tc-title-lh:1.2;--tc-sub-size:.75rem;--tc-sub-mt:.625rem;--tc-sub-mb:1.5rem;--tc-micro-label:"YOUR SKILLS, CONNECTED.";}

/* -- 3. 表单卡片内部 -- */
.login-form form{width:20rem!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}

/* -- 4. 窄屏回退（与 v3 桌面版一致）-- */
@media (max-width:900px){.login-panel{grid-template-columns:minmax(0,1fr)!important;gap:0!important;padding:1.5rem 1.25rem!important;}.side-image{display:none!important;}.login-form{justify-self:center!important;}}
@media (max-width:700px){.login-form{max-width:100%!important;padding:1.5rem!important;}}/* v4 token 修正：shadcn 的 --primary 不是品牌蓝，且 --primary-foreground 是深色 */
.login-form .login-button{background:#495AD4!important;color:#fff!important;border:0!important;box-shadow:none!important;}
.login-form .login-button:hover{background:#3a49bd!important;}
.login-form .login-button *{color:#fff!important;}
.login-form [role="checkbox"]{width:16px!important;height:16px!important;border:0!important;border-radius:3px!important;background:#495AD4!important;color:#fff!important;box-shadow:none!important;}
.login-form [role="checkbox"][data-state="unchecked"]{background:#fff!important;border:1px solid #d5dbe6!important;}
.login-form [role="checkbox"] svg{width:11px!important;height:11px!important;stroke:#fff!important;stroke-width:3.5!important;color:#fff!important;fill:none!important;}
$css$,
  form_css_mobile = $mob$/* ===== door 登录页 · 移动端版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;flex:1 1 auto!important;display:flex!important;background:#fff!important;width:100%!important;min-width:0!important;max-width:100%!important;}

.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:20px 16px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:22px!important;height:22px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:22px 22px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;width:100%!important;min-width:0!important;min-height:100vh!important;display:flex!important;flex-direction:column!important;flex:1!important;box-sizing:border-box!important;overflow-x:hidden!important;}
.login-content>div{max-width:none!important;width:100%!important;margin:0!important;display:flex!important;flex-direction:column!important;flex:1 1 auto!important;min-width:0!important;}
.login-content::after{content:"© 2026 天谋科技 · Timecho";display:block;padding:.25rem 1rem 1.25rem;text-align:center;font-size:.625rem;letter-spacing:.06em;color:#64748D;}
.login-panel{flex:1 1 auto!important;display:flex!important;flex-direction:column!important;gap:1.25rem!important;width:100%!important;max-width:none!important;min-height:0!important;margin:0!important;padding:1.25rem 1rem 0!important;background:#fff!important;border:0!important;border-radius:0!important;box-shadow:none!important;overflow:visible!important;box-sizing:border-box!important;}
.side-image{display:block!important;width:100%!important;min-width:0!important;border:0!important;align-self:stretch!important;}
.tc-story{min-height:0!important;padding:0!important;gap:0!important;}
.tc-story-copy,.tc-map,.tc-story-bottom{display:none!important;}
.tc-story-brand{gap:.875rem!important;}
.tc-story-brand img{height:1.5rem!important;}
.tc-story-brand div{padding-left:.875rem!important;}
.tc-story-brand b{font-size:.6875rem!important;}
.tc-story-brand small{font-size:.4375rem!important;letter-spacing:.12em!important;}
.login-form{width:100%!important;max-width:none!important;min-width:0!important;margin:auto 0!important;padding:1.25rem!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 22px 40px -28px,rgba(0,0,0,.1) 0 12px 28px -18px!important;box-sizing:border-box!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;--tc-micro-size:.4375rem;--tc-micro-mb:1rem;--tc-title-size:1.5rem;--tc-title-lh:1.25;--tc-sub-size:.75rem;--tc-sub-mt:.5rem;--tc-sub-mb:1.25rem;--tc-micro-label:"YOUR SKILLS, CONNECTED.";}

/* -- formSideHtml 的共享组件样式在 v4 移动端不会被注入（Casdoor v4 移动端完全不渲染 side-image），此处补齐 -- */
.login-logo-box,.panel-logo{display:none!important;}
.login-form::before{content:var(--tc-micro-label,"YOUR IDENTITY, CONNECTED.");order:-3;display:block;width:100%;margin-bottom:var(--tc-micro-mb,1.5rem);font-size:var(--tc-micro-size,.5rem);letter-spacing:.14em;color:#64748D;text-align:left;}
.login-form::after{content:"欢迎回来";order:-2;display:block;width:100%;font-size:var(--tc-title-size,2rem);font-weight:300;line-height:var(--tc-title-lh,1.2);letter-spacing:-.02em;color:#061B31;text-align:left;}
.login-form>div::before{content:"请登录您的账号以继续";display:block;margin:var(--tc-sub-mt,.625rem) 0 var(--tc-sub-mb,1.5rem);font-size:var(--tc-sub-size,.75rem);line-height:1.6;color:#64748D;text-align:left;}
.provider-img{width:22px!important;height:22px!important;margin:0!important;border-radius:0!important;content:url("https://door.infra.timecho.com/cdn/social_lark.png");object-fit:contain;}

.login-form form{width:100%!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}$mob$
 WHERE owner = 'admin' AND name = 'skills-hub';

-- tech-agent  css=10916  mobile=11373
UPDATE application SET
  form_css        = $css$/* ===== door 登录页 · 桌面版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

/* -- 1. 登录页范围内强制浅色（v4 可能被判为 dark 主题）-- */
html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;background:#fff!important;}

/* -- 2. 页面骨架 -- */
.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:64px 13px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:24px!important;height:24px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:24px 24px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;flex:1!important;display:flex!important;align-items:stretch!important;justify-content:center!important;width:100%!important;position:relative!important;}
.login-content>div{max-width:76rem!important;width:100%!important;margin:0!important;}
.login-panel{margin:0 auto!important;padding:clamp(1.5rem,4vw,3.5rem) clamp(1.5rem,4.5vw,4rem)!important;box-sizing:border-box!important;width:100%!important;max-width:76rem!important;min-height:100vh!important;display:grid!important;grid-template-columns:minmax(0,1.25fr) minmax(0,1fr)!important;gap:clamp(2rem,6vw,6rem)!important;align-items:center!important;border:0!important;border-radius:0!important;background:transparent!important;box-shadow:none!important;overflow:visible!important;}
.side-image{display:block!important;width:500px!important;max-width:100%!important;min-width:0!important;border:0!important;align-self:center!important;}
.login-form{width:100%!important;max-width:26.25rem!important;min-width:0!important;justify-self:center!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;padding:clamp(1.5rem,3vw,2.5rem)!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 30px 45px -30px,rgba(0,0,0,.1) 0 18px 36px -18px!important;box-sizing:border-box!important;--tc-micro-size:.5rem;--tc-micro-mb:1.5rem;--tc-title-size:2rem;--tc-title-lh:1.2;--tc-sub-size:.75rem;--tc-sub-mt:.625rem;--tc-sub-mb:1.5rem;--tc-micro-label:"YOUR WORKSPACE, CONNECTED.";}

/* -- 3. 表单卡片内部 -- */
.login-form form{width:20rem!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}

/* -- 4. 窄屏回退（与 v3 桌面版一致）-- */
@media (max-width:900px){.login-panel{grid-template-columns:minmax(0,1fr)!important;gap:0!important;padding:1.5rem 1.25rem!important;}.side-image{display:none!important;}.login-form{justify-self:center!important;}}
@media (max-width:700px){.login-form{max-width:100%!important;padding:1.5rem!important;}}/* v4 token 修正：shadcn 的 --primary 不是品牌蓝，且 --primary-foreground 是深色 */
.login-form .login-button{background:#495AD4!important;color:#fff!important;border:0!important;box-shadow:none!important;}
.login-form .login-button:hover{background:#3a49bd!important;}
.login-form .login-button *{color:#fff!important;}
.login-form [role="checkbox"]{width:16px!important;height:16px!important;border:0!important;border-radius:3px!important;background:#495AD4!important;color:#fff!important;box-shadow:none!important;}
.login-form [role="checkbox"][data-state="unchecked"]{background:#fff!important;border:1px solid #d5dbe6!important;}
.login-form [role="checkbox"] svg{width:11px!important;height:11px!important;stroke:#fff!important;stroke-width:3.5!important;color:#fff!important;fill:none!important;}
$css$,
  form_css_mobile = $mob$/* ===== door 登录页 · 移动端版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;flex:1 1 auto!important;display:flex!important;background:#fff!important;width:100%!important;min-width:0!important;max-width:100%!important;}

.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:20px 16px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:22px!important;height:22px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:22px 22px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;width:100%!important;min-width:0!important;min-height:100vh!important;display:flex!important;flex-direction:column!important;flex:1!important;box-sizing:border-box!important;overflow-x:hidden!important;}
.login-content>div{max-width:none!important;width:100%!important;margin:0!important;display:flex!important;flex-direction:column!important;flex:1 1 auto!important;min-width:0!important;}
.login-content::after{content:"© 2026 天谋科技 · Timecho";display:block;padding:.25rem 1rem 1.25rem;text-align:center;font-size:.625rem;letter-spacing:.06em;color:#64748D;}
.login-panel{flex:1 1 auto!important;display:flex!important;flex-direction:column!important;gap:1.25rem!important;width:100%!important;max-width:none!important;min-height:0!important;margin:0!important;padding:1.25rem 1rem 0!important;background:#fff!important;border:0!important;border-radius:0!important;box-shadow:none!important;overflow:visible!important;box-sizing:border-box!important;}
.side-image{display:block!important;width:100%!important;min-width:0!important;border:0!important;align-self:stretch!important;}
.tc-story{min-height:0!important;padding:0!important;gap:0!important;}
.tc-story-copy,.tc-map,.tc-story-bottom{display:none!important;}
.tc-story-brand{gap:.875rem!important;}
.tc-story-brand img{height:1.5rem!important;}
.tc-story-brand div{padding-left:.875rem!important;}
.tc-story-brand b{font-size:.6875rem!important;}
.tc-story-brand small{font-size:.4375rem!important;letter-spacing:.12em!important;}
.login-form{width:100%!important;max-width:none!important;min-width:0!important;margin:auto 0!important;padding:1.25rem!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 22px 40px -28px,rgba(0,0,0,.1) 0 12px 28px -18px!important;box-sizing:border-box!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;--tc-micro-size:.4375rem;--tc-micro-mb:1rem;--tc-title-size:1.5rem;--tc-title-lh:1.25;--tc-sub-size:.75rem;--tc-sub-mt:.5rem;--tc-sub-mb:1.25rem;--tc-micro-label:"YOUR WORKSPACE, CONNECTED.";}

/* -- formSideHtml 的共享组件样式在 v4 移动端不会被注入（Casdoor v4 移动端完全不渲染 side-image），此处补齐 -- */
.login-logo-box,.panel-logo{display:none!important;}
.login-form::before{content:var(--tc-micro-label,"YOUR IDENTITY, CONNECTED.");order:-3;display:block;width:100%;margin-bottom:var(--tc-micro-mb,1.5rem);font-size:var(--tc-micro-size,.5rem);letter-spacing:.14em;color:#64748D;text-align:left;}
.login-form::after{content:"欢迎回来";order:-2;display:block;width:100%;font-size:var(--tc-title-size,2rem);font-weight:300;line-height:var(--tc-title-lh,1.2);letter-spacing:-.02em;color:#061B31;text-align:left;}
.login-form>div::before{content:"请登录您的账号以继续";display:block;margin:var(--tc-sub-mt,.625rem) 0 var(--tc-sub-mb,1.5rem);font-size:var(--tc-sub-size,.75rem);line-height:1.6;color:#64748D;text-align:left;}
.provider-img{width:22px!important;height:22px!important;margin:0!important;border-radius:0!important;content:url("https://door.infra.timecho.com/cdn/social_lark.png");object-fit:contain;}

.login-form form{width:100%!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}$mob$
 WHERE owner = 'admin' AND name = 'tech-agent';

-- timecho-license-server  css=10914  mobile=11371
UPDATE application SET
  form_css        = $css$/* ===== door 登录页 · 桌面版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

/* -- 1. 登录页范围内强制浅色（v4 可能被判为 dark 主题）-- */
html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;background:#fff!important;}

/* -- 2. 页面骨架 -- */
.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:64px 13px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:24px!important;height:24px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:24px 24px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;flex:1!important;display:flex!important;align-items:stretch!important;justify-content:center!important;width:100%!important;position:relative!important;}
.login-content>div{max-width:76rem!important;width:100%!important;margin:0!important;}
.login-panel{margin:0 auto!important;padding:clamp(1.5rem,4vw,3.5rem) clamp(1.5rem,4.5vw,4rem)!important;box-sizing:border-box!important;width:100%!important;max-width:76rem!important;min-height:100vh!important;display:grid!important;grid-template-columns:minmax(0,1.25fr) minmax(0,1fr)!important;gap:clamp(2rem,6vw,6rem)!important;align-items:center!important;border:0!important;border-radius:0!important;background:transparent!important;box-shadow:none!important;overflow:visible!important;}
.side-image{display:block!important;width:500px!important;max-width:100%!important;min-width:0!important;border:0!important;align-self:center!important;}
.login-form{width:100%!important;max-width:26.25rem!important;min-width:0!important;justify-self:center!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;padding:clamp(1.5rem,3vw,2.5rem)!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 30px 45px -30px,rgba(0,0,0,.1) 0 18px 36px -18px!important;box-sizing:border-box!important;--tc-micro-size:.5rem;--tc-micro-mb:1.5rem;--tc-title-size:2rem;--tc-title-lh:1.2;--tc-sub-size:.75rem;--tc-sub-mt:.625rem;--tc-sub-mb:1.5rem;--tc-micro-label:"YOUR LICENSE, CONNECTED.";}

/* -- 3. 表单卡片内部 -- */
.login-form form{width:20rem!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}

/* -- 4. 窄屏回退（与 v3 桌面版一致）-- */
@media (max-width:900px){.login-panel{grid-template-columns:minmax(0,1fr)!important;gap:0!important;padding:1.5rem 1.25rem!important;}.side-image{display:none!important;}.login-form{justify-self:center!important;}}
@media (max-width:700px){.login-form{max-width:100%!important;padding:1.5rem!important;}}/* v4 token 修正：shadcn 的 --primary 不是品牌蓝，且 --primary-foreground 是深色 */
.login-form .login-button{background:#495AD4!important;color:#fff!important;border:0!important;box-shadow:none!important;}
.login-form .login-button:hover{background:#3a49bd!important;}
.login-form .login-button *{color:#fff!important;}
.login-form [role="checkbox"]{width:16px!important;height:16px!important;border:0!important;border-radius:3px!important;background:#495AD4!important;color:#fff!important;box-shadow:none!important;}
.login-form [role="checkbox"][data-state="unchecked"]{background:#fff!important;border:1px solid #d5dbe6!important;}
.login-form [role="checkbox"] svg{width:11px!important;height:11px!important;stroke:#fff!important;stroke-width:3.5!important;color:#fff!important;fill:none!important;}
$css$,
  form_css_mobile = $mob$/* ===== door 登录页 · 移动端版式（v4 shadcn/ui 移植自 v3 Ant Design）===== */

html:has(.login-background),body:has(.login-background){background:#fff!important;}
body:has(.login-background){color:#1f1f1f!important;}
.login-background{--background:0 0% 100%;--foreground:0 0% 9%;--card:0 0% 100%;--card-foreground:0 0% 9%;--popover:0 0% 100%;--popover-foreground:0 0% 9%;--secondary:0 0% 96%;--secondary-foreground:0 0% 9%;--muted:0 0% 96%;--muted-foreground:0 0% 44%;--accent:0 0% 96%;--accent-foreground:0 0% 9%;--border:0 0% 90%;--input:0 0% 90%;--ring:0 0% 87%;flex:1 1 auto!important;display:flex!important;background:#fff!important;width:100%!important;min-width:0!important;max-width:100%!important;}

.login-topbar{position:fixed!important;top:0!important;right:0!important;z-index:50!important;padding:20px 16px 0 0!important;gap:0!important;}
.login-topbar>button{color:#1f1f1f!important;background-color:transparent!important;}
.login-topbar>button:hover{color:#061b31!important;background-color:transparent!important;}
.login-topbar svg{width:22px!important;height:22px!important;}
.login-topbar>button:first-child>svg{display:none!important;}.login-topbar>button:first-child{background-image:url("data:image/svg+xml,%3Csvg xmlns=%27http://www.w3.org/2000/svg%27 viewBox=%2764 64 896 896%27 fill=%27%231f1f1f%27%3E%3Cpath d=%27M854.4 800.9c.2-.3.5-.6.7-.9C920.6 722.1 960 621.7 960 512s-39.4-210.1-104.8-288c-.2-.3-.5-.5-.7-.8-1.1-1.3-2.1-2.5-3.2-3.7-.4-.5-.8-.9-1.2-1.4l-4.1-4.7-.1-.1c-1.5-1.7-3.1-3.4-4.6-5.1l-.1-.1c-3.2-3.4-6.4-6.8-9.7-10.1l-.1-.1-4.8-4.8-.3-.3c-1.5-1.5-3-2.9-4.5-4.3-.5-.5-1-1-1.6-1.5-1-1-2-1.9-3-2.8-.3-.3-.7-.6-1-1C736.4 109.2 629.5 64 512 64s-224.4 45.2-304.3 119.2c-.3.3-.7.6-1 1-1 .9-2 1.9-3 2.9-.5.5-1 1-1.6 1.5-1.5 1.4-3 2.9-4.5 4.3l-.3.3-4.8 4.8-.1.1c-3.3 3.3-6.5 6.7-9.7 10.1l-.1.1c-1.6 1.7-3.1 3.4-4.6 5.1l-.1.1c-1.4 1.5-2.8 3.1-4.1 4.7-.4.5-.8.9-1.2 1.4-1.1 1.2-2.1 2.5-3.2 3.7-.2.3-.5.5-.7.8C103.4 301.9 64 402.3 64 512s39.4 210.1 104.8 288c.2.3.5.6.7.9l3.1 3.7c.4.5.8.9 1.2 1.4l4.1 4.7c0 .1.1.1.1.2 1.5 1.7 3 3.4 4.6 5l.1.1c3.2 3.4 6.4 6.8 9.6 10.1l.1.1c1.6 1.6 3.1 3.2 4.7 4.7l.3.3c3.3 3.3 6.7 6.5 10.1 9.6 80.1 74 187 119.2 304.5 119.2s224.4-45.2 304.3-119.2a300 300 0 0010-9.6l.3-.3c1.6-1.6 3.2-3.1 4.7-4.7l.1-.1c3.3-3.3 6.5-6.7 9.6-10.1l.1-.1c1.5-1.7 3.1-3.3 4.6-5 0-.1.1-.1.1-.2 1.4-1.5 2.8-3.1 4.1-4.7.4-.5.8-.9 1.2-1.4a99 99 0 003.3-3.7zm4.1-142.6c-13.8 32.6-32 62.8-54.2 90.2a444.07 444.07 0 00-81.5-55.9c11.6-46.9 18.8-98.4 20.7-152.6H887c-3 40.9-12.6 80.6-28.5 118.3zM887 484H743.5c-1.9-54.2-9.1-105.7-20.7-152.6 29.3-15.6 56.6-34.4 81.5-55.9A373.86 373.86 0 01887 484zM658.3 165.5c39.7 16.8 75.8 40 107.6 69.2a394.72 394.72 0 01-59.4 41.8c-15.7-45-35.8-84.1-59.2-115.4 3.7 1.4 7.4 2.9 11 4.4zm-90.6 700.6c-9.2 7.2-18.4 12.7-27.7 16.4V697a389.1 389.1 0 01115.7 26.2c-8.3 24.6-17.9 47.3-29 67.8-17.4 32.4-37.8 58.3-59 75.1zm59-633.1c11 20.6 20.7 43.3 29 67.8A389.1 389.1 0 01540 327V141.6c9.2 3.7 18.5 9.1 27.7 16.4 21.2 16.7 41.6 42.6 59 75zM540 640.9V540h147.5c-1.6 44.2-7.1 87.1-16.3 127.8l-.3 1.2A445.02 445.02 0 00540 640.9zm0-156.9V383.1c45.8-2.8 89.8-12.5 130.9-28.1l.3 1.2c9.2 40.7 14.7 83.5 16.3 127.8H540zm-56 56v100.9c-45.8 2.8-89.8 12.5-130.9 28.1l-.3-1.2c-9.2-40.7-14.7-83.5-16.3-127.8H484zm-147.5-56c1.6-44.2 7.1-87.1 16.3-127.8l.3-1.2c41.1 15.6 85 25.3 130.9 28.1V484H336.5zM484 697v185.4c-9.2-3.7-18.5-9.1-27.7-16.4-21.2-16.7-41.7-42.7-59.1-75.1-11-20.6-20.7-43.3-29-67.8 37.2-14.6 75.9-23.3 115.8-26.1zm0-370a389.1 389.1 0 01-115.7-26.2c8.3-24.6 17.9-47.3 29-67.8 17.4-32.4 37.8-58.4 59.1-75.1 9.2-7.2 18.4-12.7 27.7-16.4V327zM365.7 165.5c3.7-1.5 7.3-3 11-4.4-23.4 31.3-43.5 70.4-59.2 115.4-21-12-40.9-26-59.4-41.8 31.8-29.2 67.9-52.4 107.6-69.2zM165.5 365.7c13.8-32.6 32-62.8 54.2-90.2 24.9 21.5 52.2 40.3 81.5 55.9-11.6 46.9-18.8 98.4-20.7 152.6H137c3-40.9 12.6-80.6 28.5-118.3zM137 540h143.5c1.9 54.2 9.1 105.7 20.7 152.6a444.07 444.07 0 00-81.5 55.9A373.86 373.86 0 01137 540zm228.7 318.5c-39.7-16.8-75.8-40-107.6-69.2 18.5-15.8 38.4-29.7 59.4-41.8 15.7 45 35.8 84.1 59.2 115.4-3.7-1.4-7.4-2.9-11-4.4zm292.6 0c-3.7 1.5-7.3 3-11 4.4 23.4-31.3 43.5-70.4 59.2-115.4 21 12 40.9 26 59.4 41.8a373.81 373.81 0 01-107.6 69.2z%27/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:center center!important;background-size:22px 22px!important;}.login-topbar>button+button{display:none!important;}
.login-background>footer{display:none!important;}
.login-content{margin:0!important;padding:0!important;width:100%!important;min-width:0!important;min-height:100vh!important;display:flex!important;flex-direction:column!important;flex:1!important;box-sizing:border-box!important;overflow-x:hidden!important;}
.login-content>div{max-width:none!important;width:100%!important;margin:0!important;display:flex!important;flex-direction:column!important;flex:1 1 auto!important;min-width:0!important;}
.login-content::after{content:"© 2026 天谋科技 · Timecho";display:block;padding:.25rem 1rem 1.25rem;text-align:center;font-size:.625rem;letter-spacing:.06em;color:#64748D;}
.login-panel{flex:1 1 auto!important;display:flex!important;flex-direction:column!important;gap:1.25rem!important;width:100%!important;max-width:none!important;min-height:0!important;margin:0!important;padding:1.25rem 1rem 0!important;background:#fff!important;border:0!important;border-radius:0!important;box-shadow:none!important;overflow:visible!important;box-sizing:border-box!important;}
.side-image{display:block!important;width:100%!important;min-width:0!important;border:0!important;align-self:stretch!important;}
.tc-story{min-height:0!important;padding:0!important;gap:0!important;}
.tc-story-copy,.tc-map,.tc-story-bottom{display:none!important;}
.tc-story-brand{gap:.875rem!important;}
.tc-story-brand img{height:1.5rem!important;}
.tc-story-brand div{padding-left:.875rem!important;}
.tc-story-brand b{font-size:.6875rem!important;}
.tc-story-brand small{font-size:.4375rem!important;letter-spacing:.12em!important;}
.login-form{width:100%!important;max-width:none!important;min-width:0!important;margin:auto 0!important;padding:1.25rem!important;border:1px solid #E5EDF5!important;border-radius:.75rem!important;background:#fff!important;box-shadow:rgba(50,50,93,.25) 0 22px 40px -28px,rgba(0,0,0,.1) 0 12px 28px -18px!important;box-sizing:border-box!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;--tc-micro-size:.4375rem;--tc-micro-mb:1rem;--tc-title-size:1.5rem;--tc-title-lh:1.25;--tc-sub-size:.75rem;--tc-sub-mt:.5rem;--tc-sub-mb:1.25rem;--tc-micro-label:"YOUR LICENSE, CONNECTED.";}

/* -- formSideHtml 的共享组件样式在 v4 移动端不会被注入（Casdoor v4 移动端完全不渲染 side-image），此处补齐 -- */
.login-logo-box,.panel-logo{display:none!important;}
.login-form::before{content:var(--tc-micro-label,"YOUR IDENTITY, CONNECTED.");order:-3;display:block;width:100%;margin-bottom:var(--tc-micro-mb,1.5rem);font-size:var(--tc-micro-size,.5rem);letter-spacing:.14em;color:#64748D;text-align:left;}
.login-form::after{content:"欢迎回来";order:-2;display:block;width:100%;font-size:var(--tc-title-size,2rem);font-weight:300;line-height:var(--tc-title-lh,1.2);letter-spacing:-.02em;color:#061B31;text-align:left;}
.login-form>div::before{content:"请登录您的账号以继续";display:block;margin:var(--tc-sub-mt,.625rem) 0 var(--tc-sub-mb,1.5rem);font-size:var(--tc-sub-size,.75rem);line-height:1.6;color:#64748D;text-align:left;}
.provider-img{width:22px!important;height:22px!important;margin:0!important;border-radius:0!important;content:url("https://door.infra.timecho.com/cdn/social_lark.png");object-fit:contain;}

.login-form form{width:100%!important;}
/* v4 组件 → v3 视觉（桌面/移动一致） */
.login-form form{max-width:100%!important;display:flex!important;flex-direction:column!important;align-items:stretch!important;box-sizing:border-box!important;}
.login-form form>div{margin:0!important;}
.login-form form>div+div{margin-top:25px!important;}
.login-form form>div:first-child>div:has(>span.h-px){display:none!important;}
.login-form form>div:first-child>div:last-child{margin-top:8px!important;display:block!important;}
.login-form form>div:first-child>div:last-child>button{display:flex!important;width:100%!important;height:46px!important;margin:0!important;padding:0 16px!important;align-items:center!important;justify-content:center!important;gap:10px!important;border:1px solid #e6e8ef!important;border-radius:8px!important;background:#fff!important;box-shadow:none!important;transition:all .2s;}
.login-form form>div:first-child>div:last-child>button:hover{border-color:#495ad4!important;background:#fafbff!important;}
.login-form form>div:first-child>div:last-child>button::after{content:"使用飞书登录";color:#1f2430;font-size:14px;font-weight:500;}
.login-form .login-username,.login-form .login-password{display:block!important;width:100%!important;}
.login-form .login-username>label,.login-form .login-password>label{display:none!important;}
.login-form .login-username>input,.login-form .login-password>div{margin-top:0!important;width:100%!important;}
.login-form .login-username input,.login-form .login-password input{height:40px!important;border:1px solid #E5E5E5!important;border-radius:6px!important;background-color:#fff!important;box-shadow:none!important;font-size:14px!important;color:#1f1f1f!important;}
.login-form .login-username input::placeholder,.login-form .login-password input::placeholder{color:#a3a3a3!important;}
.login-form .login-username input:focus,.login-form .login-password input:focus,.login-form .login-username input:focus-visible,.login-form .login-password input:focus-visible{outline:none!important;box-shadow:none!important;border-color:#495ad4!important;}
/* v4 输入框内前置图标（复刻 v3 Ant affix 前缀图标） */
.login-form .login-username input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2'/%3E%3Ccircle cx='12' cy='7' r='4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-password input{background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23a8a8a8' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3E%3Crect width='18' height='11' x='3' y='11' rx='2' ry='2'/%3E%3Cpath d='M7 11V7a5 5 0 0 1 10 0v4'/%3E%3C/svg%3E")!important;background-repeat:no-repeat!important;background-position:13px center!important;background-size:16px 16px!important;padding-left:40px!important;}
.login-form .login-forget-password{display:flex!important;width:100%!important;align-items:center!important;justify-content:space-between!important;}
.login-form .login-auto-signin{color:#1f1f1f!important;font-size:14px!important;line-height:20px!important;}
.login-form .login-forget-password a{color:#1f1f1f!important;font-size:14px!important;font-weight:400!important;text-decoration:none!important;}
.login-form .login-button{height:40px!important;width:100%!important;padding:0!important;border-radius:8px!important;font-size:16px!important;font-weight:600!important;box-shadow:none!important;}
.login-form form>.text-center>div{margin:0!important;width:100%!important;}$mob$
 WHERE owner = 'admin' AND name = 'timecho-license-server';

COMMIT;

-- 执行后复核（应为 13 行，has_v4_css / has_token_fix 均为 t）
SELECT name, length(form_css) AS css_len, length(form_css_mobile) AS mob_len,
       (form_css LIKE '%login-topbar%') AS has_v4_css,
       (form_css LIKE '%--primary 不是品牌蓝%') AS has_token_fix
  FROM application WHERE coalesce(form_css,'') <> '' ORDER BY name;
