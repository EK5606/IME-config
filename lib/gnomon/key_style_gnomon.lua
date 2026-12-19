--[[
key_style_gnomon.lua —— Gnomon 按键样式（派生自 lib/key_style.lua）

只覆盖与公共样式的差异：
  1. 字母键字号 25 -> 22
  2. 回车键使用 enter_text 白图标，按下时保持蓝底
]]

local base = safe_require("key_style")

return merge(base, {
  base = key {
    key_text_size = 22,
  },

  mantle = key {
    key_text_size = 22,
  },

  crust = key {
    key_text_size = 22,
  },

})
