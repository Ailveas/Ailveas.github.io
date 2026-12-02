# 如果你能看到的话

Hexo 7.3.0 + Fluid 1.9.9，站点 https://ailveas.github.io

## 日常流程

| 想做的事 | 怎么做 |
| --- | --- |
| 写新文章 | 在 `source/_posts/` 新建 `xxx.md` |
| 改站名/作者/网址 | `_config.yml` |
| 改颜色/头图/导航/页脚 | `_config.fluid.yml` |
| 换头像/favicon/背景图 | 替换 `source/img/` 下的文件 |
| 改关于页正文 | `source/about/index.md` |
| 本地预览 | 双击 `preview.cmd`，浏览器打开 http://localhost:4000 |
| 发布上线 | 双击 `publish.cmd` |

## 文章格式

```markdown
---
title: 标题
date: 2026-12-02 21:00:00
tags: [天空]
categories: [随笔]
---

正文。图片放 `source/img/`，用 `![](/img/xxx.png)` 引用。
```

## 发布脚本做了什么

`publish.cmd` 依次执行：clean → generate → deploy 到 `gh-pages` 分支 → 把源码提交并推送到 `main`。

**不要手动跑 `hexo deploy`**：脚本会先设置 git 身份为 `Ailveas <ailveas@users.noreply.github.com>`。
直接跑会让全局身份（主号）写进公开的 gh-pages 提交历史。

## 生效时间

GitHub Pages 的 CDN 缓存是 10 分钟，发布后最多等这么久才会在裸链接上看到新内容。
急的话在 URL 后面加 `?v=1` 绕过缓存查看。

## 反索引开关

站点默认不让搜索引擎收录，靠两个文件：

| 文件 | 作用 |
| --- | --- |
| `source/robots.txt` | 告诉所有爬虫 `Disallow: /`，整站禁止抓取 |
| `scripts/noindex.js` | Hexo 过滤器，给每个 HTML 页面的 `<head>` 注入 `<meta name="robots" content="noindex, nofollow, noarchive, nosnippet">` |

两者要一起用：robots.txt 挡不住被人贴链接后的直接抓取，noindex 挡不住不守规矩的爬虫。

想恢复被收录：删掉这两个文件，重新发布，再去 Google Search Console 提交 sitemap.xml。索引消失通常要几天到几周。
