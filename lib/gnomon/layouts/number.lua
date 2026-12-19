local S = safe_require("gnomon.key_style_gnomon")

return keyboard {
  name = "Number",
  author = "Gnomon",
  ascii_mode = true,
  reset_ascii_mode = true,
  label_transform = "NONE",
  lock = false,

  rows = {
    row {
      keys = {
        key(merge(S.func, key { click = "+", long_click = "%" })),
        key(merge(S.number, key { click = "1" })),
        key(merge(S.number, key { click = "2" })),
        key(merge(S.number, key { click = "3" })),
        key(merge(S.func, key { click = "*", long_click = "×" })),
      },
    },
    row {
      keys = {
        key(merge(S.func, key { click = "-", long_click = "$" })),
        key(merge(S.number, key { click = "4" })),
        key(merge(S.number, key { click = "5" })),
        key(merge(S.number, key { click = "6" })),
        key(merge(S.func, key { click = "Slash", long_click = "÷" })),
      },
    },
    row {
      keys = {
        key(merge(S.func, key { click = "Paren", long_click = "Bracket" })),
        key(merge(S.number, key { click = "7" })),
        key(merge(S.number, key { click = "8" })),
        key(merge(S.number, key { click = "9" })),
        key(merge(S.backspace, key { click = "BackSpace", key_text_size = 23 })),
      },
    },
    row {
      keys = {
        key(merge(S.func, key {
          ascii_label = { { text = "返回" } },
          label = { { text = "返回" } },
          click = "KeyboardDefault",
        })),
        key(merge(S.space, key {
          click = "Space",
          label_symbol = { { text = "日期" } },
        })),
        key(merge(S.number, key { click = "0" })),
        key(merge(S.func, key {
          click = ".",
          label_symbol = { { text = "金额" } },
        })),
        key(merge(S.enter, key { click = "Enter" })),
      },
    },
  },
}
