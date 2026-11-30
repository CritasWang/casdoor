# Casdoor 登录页定制（v4.32.0）

这两个文件是 **Timecho 单点登录页** 的完整定义。它不写在代码里，而是存在 Casdoor 数据库的
`application` 表上——每个应用三列：`form_css`（桌面样式）、`form_css_mobile`（移动样式）、
`form_side_html`（左侧品牌叙事面板 HTML，本次未改动）。

## 为什么在这里

v4.0.0 把前端从 Ant Design 换成了 shadcn/ui + Tailwind，`.ant-layout` / `.loginBackground` 这类
选择器整片失效。这两个 SQL 就是把 v3 的版式搬到 v4 DOM 上的结果，**必须与镜像一起发布**：
代码回滚不会还原它，它只能从这两个文件或数据库备份里恢复。

## 文件

| 文件 | 作用 | 幂等 |
|---|---|---|
| `casdoor-v4-rollout.sql` | 13 个应用的 `form_css` / `form_css_mobile` 全量写入（覆盖式） | 是（整体覆盖） |
| `casdoor-v4-rollout-autofill.sql` | 追加修正 Chrome 深色模式下自动填充的灰底白字 | 是（`-webkit-autofill` 已存在则跳过） |

## 应用方式

```bash
# 0) 先备份，回滚只靠它
docker exec postgresql-db-1 pg_dump -U admin -Fc casdoor > /root/casdoor-pre-loginpage-$(date -u +%Y%m%dT%H%M%SZ).dump

# 1) 基础版式（必须）
docker cp casdoor-v4-rollout.sql postgresql-db-1:/tmp/rollout.sql
docker exec postgresql-db-1 psql -U admin -d casdoor -v ON_ERROR_STOP=1 -f /tmp/rollout.sql

# 2) 自动填充修正（必须，顺序在 1 之后）
docker cp casdoor-v4-rollout-autofill.sql postgresql-db-1:/tmp/autofill.sql
docker exec postgresql-db-1 psql -U admin -d casdoor -v ON_ERROR_STOP=1 -f /tmp/autofill.sql
```

无需重启：Casdoor 每次请求都会读应用配置，刷新浏览器即可生效（CSS 由前端运行时注入 `<style>`，
所以 `curl` 看不到，要看渲染后的 DOM）。

## 验收

```sql
select name,
       length(form_css)        as css,
       (form_css like '%login-topbar%')      as has_v4_css,
       (form_css like '%webkit-autofill%')   as has_autofill_fix
  from application where coalesce(form_css,'') <> '' order by name;
```

期望：13 行，`has_v4_css` 与 `has_autofill_fix` 全为 `t`。

## v3 → v4 的 DOM 映射（改动这些样式前先读）

| v3 | v4 |
|---|---|
| `div.ant-layout > main.ant-layout-content > div.loginBackground` | `div.login-background`（页面根，`login-content` 变成它的兄弟） |
| `footer.ant-layout-footer` | `div.login-background > footer`（无 class） |
| `.loginBackground` | `.login-background` |
| `.login-form` / `.login-panel` / `.login-content` / `.side-image` | 保持不变 |
| `.ant-*` 其余选择器 | 全部消失 |

另外两个 v4 特有的坑（已在样式里处理）：

1. **shadcn 的设计变量不是品牌色**：登录按钮用 `bg-primary`，而 `--primary` 偏紫、
   `--primary-foreground` 是深色——不覆盖就会得到紫底黑字。复选框同理（Radix `<button role="checkbox">`）。
2. **v4 默认深色**：根节点带 `dark:` 变体，样式里已强制浅色，否则整页发黑。

## 回滚

恢复升级前的数据库备份即可（登录页样式随 `application` 表一起回滚）：

```bash
/root/casdoor-v4-rollback/rollback.sh          # 打印计划
/root/casdoor-v4-rollback/rollback.sh --yes    # 停容器 → 重建库 → pg_restore → 起回 v3 镜像
```

该脚本默认使用 `casdoor-pre-v4cutover-20261130T082117Z.dump`（本次上线前的快照）。