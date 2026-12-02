/* 反索引：给每个页面注入 noindex。
 * 由 scripts/ 目录自动加载，无需改动主题文件。
 * 想恢复被搜索引擎收录：删掉本文件后重新发布。
 */

'use strict';

const ROBOTS_META = '<meta name="robots" content="noindex, nofollow, noarchive, nosnippet">';

hexo.extend.filter.register('after_render:html', function (str) {
  if (typeof str !== 'string' || str.indexOf(ROBOTS_META) !== -1) return str;
  return str.replace(/<head(\s[^>]*)?>/i, function (m) {
    return m + '\n  ' + ROBOTS_META;
  });
}, 9);
