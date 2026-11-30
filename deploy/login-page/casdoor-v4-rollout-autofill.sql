-- 追加：修正 Chrome 自动填充（深色模式下灰底白字）的样式
-- 幂等：已包含 -webkit-autofill 的应用不会重复追加
SET client_encoding = 'UTF8';
BEGIN;
DO $do$
DECLARE fix text := $fix$/* 浏览器自动填充：Chrome 在深色模式下会给已填充的输入框铺灰底白字，这里强制回填浅色，与版式一致 */
.login-form input:-webkit-autofill,.login-form input:-webkit-autofill:hover,.login-form input:-webkit-autofill:focus,.login-form input:-webkit-autofill:active{-webkit-text-fill-color:#1f2430!important;-webkit-box-shadow:0 0 0 1000px #fff inset!important;box-shadow:0 0 0 1000px #fff inset!important;caret-color:#1f2430!important;border-color:#e6e8ef!important;transition:background-color 99999s ease-in-out 0s!important;}$fix$;
BEGIN
  UPDATE application
     SET form_css        = coalesce(form_css,'')        || fix,
         form_css_mobile = coalesce(form_css_mobile,'') || fix
   WHERE coalesce(form_css,'') <> ''
     AND position('-webkit-autofill' in coalesce(form_css,'')) = 0;
  RAISE NOTICE 'affected rows: %', (SELECT count(*) FROM application WHERE coalesce(form_css,'') <> '' AND position('-webkit-autofill' in coalesce(form_css,'')) > 0);
END $do$;
COMMIT;

SELECT name, length(form_css) AS css, (form_css LIKE '%webkit-autofill%') AS has_autofill_fix
  FROM application WHERE coalesce(form_css,'') <> '' ORDER BY name;