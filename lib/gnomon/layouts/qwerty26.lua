local S = safe_require("gnomon.key_style_gnomon")
local METRICS = safe_require("metrics")
local m = METRICS.current

return keyboard {
  name = "26 Keys",
  author = "Gnomon",
  ascii_mode = false,
  reset_ascii_mode = true,
  label_transform = "UPPERCASE",
  lock = true,

  -- 高度由 metrics 统一锚定，所有键盘布局共用 style.keyboard_height
  rows = {
    -- number row
    row {
      height = m.rows.number,
      keys = {
        key(merge(S.number, key { click = "1", label_symbol = {
          { text = { "①" }, align = "right", valign = "bottom" }
        }, swipe_down = "①" })),
        key(merge(S.number, key { click = "2", label_symbol = {
          { text = { "②" }, align = "right", valign = "bottom" }
        }, swipe_down = "②" })),
        key(merge(S.number, key { click = "3", label_symbol = {
          { text = { "③" }, align = "right", valign = "bottom" }
        }, swipe_down = "③" })),
        key(merge(S.number, key { click = "4", label_symbol = {
          { text = { "④" }, align = "right", valign = "bottom" }
        }, swipe_down = "④" })),
        key(merge(S.number, key { click = "5", label_symbol = {
          { text = { "⑤" }, align = "right", valign = "bottom" }
        }, swipe_down = "⑤" })),
        key(merge(S.number, key { click = "6", label_symbol = {
          { text = { "⑥" }, align = "right", valign = "bottom" }
        }, swipe_down = "⑥" })),
        key(merge(S.number, key { click = "7", label_symbol = {
          { text = { "⑦" }, align = "right", valign = "bottom" }
        }, swipe_down = "⑦" })),
        key(merge(S.number, key { click = "8", label_symbol = {
          { text = { "⑧" }, align = "right", valign = "bottom" }
        }, swipe_down = "⑧" })),
        key(merge(S.number, key { click = "9", label_symbol = {
          { text = { "⑨" }, align = "right", valign = "bottom" }
        }, swipe_down = "⑨" })),
        key(merge(S.number, key { click = "0", label_symbol = {
          { text = { "⓪" }, align = "right", valign = "bottom" }
        }, swipe_down = "⓪" })),
      },
    },

    -- q-p row
    row {
      height = m.rows.letter,
      keys = {
        key(merge(S.base, key { click = "q", label_symbol = {
          { text = { "`" }, align = "right", valign = "top" }
        }, swipe_up = "`", popup = { "Q" } })),
        key(merge(S.base, key { click = "w", label_symbol = {
          { text = { "<" }, align = "justify" }
        }, swipe_up = "<", popup = { "W" } })),
        key(merge(S.base, key { click = "e", label_symbol = {
          { text = { ">" }, align = "right", valign = "top"}
        }, swipe_up = ">", popup = { "E" } })),
        key(merge(S.base, key { click = "r", label_symbol = {
          { text = { "-" }, align = "right", valign = "top"}
        }, swipe_up = "-", popup = { "R" } })),
        key(merge(S.base, key { click = "t", label_symbol = {
          { text = { "|" }, align = "right", valign = "top"}
        }, swipe_up = "|", popup = { "T" } })),
        key(merge(S.base, key { click = "y", label_symbol = {
          { text = { "^" }, align = "right", valign = "top"}
        }, swipe_up = "^", popup = { "Y" } })),
        key(merge(S.base, key { click = "u", label_symbol = {
          { text = { "{" }, align = "right", valign = "top"}
        }, swipe_up = "{", popup = { "U" } })),
        key(merge(S.base, key { click = "i", label_symbol = {
          { text = { "}" }, align = "right", valign = "top"}
        }, swipe_up = "}", popup = { "I" } })),
        key(merge(S.base, key { click = "o", label_symbol = {
          { text = { "$" }, align = "right", valign = "top"}
        }, swipe_up = "$", popup = { "O" } })),
        key(merge(S.base, key { click = "p", label_symbol = {
          { text = { ";" }, align = "right", valign = "top"}
        }, swipe_up = ";", swipe_down = "Page_up", popup = { "P", "·", "§" } })),
      },
    },

    -- a-l row
    row {
      height = m.rows.letter,
      keys = {
        key { spacer = true, width = 0.05 },
        key(merge(S.mantle, key { click = "a", label_symbol = {
          { text = { "!" }, align = "right", valign = "top" }
        }, swipe_up = "!", swipe_down = "SelectAll", popup = { "A" } })),
        key(merge(S.mantle, key { click = "s", label_symbol = {
          { text = { "*" }, align = "right", valign = "top" }
        }, swipe_up = "*", popup = { "S" } })),
        key(merge(S.mantle, key { click = "d", label_symbol = {
          { text = { "/" }, align = "right", valign = "top" }
        }, swipe_up = "/", popup = { "D" } })),
        key(merge(S.mantle, key { click = "f", label_symbol = {
          { text = { "=" }, align = "right", valign = "top" }
        }, swipe_up = "=", popup = { "F" } })),
        key(merge(S.mantle, key { click = "g", label_symbol = {
          { text = { ":" }, align = "right", valign = "top" }
        }, swipe_up = ":", popup = { "G", "WindowMenu" } })),
        key(merge(S.mantle, key { click = "h", label_symbol = {
          { text = { "#" }, align = "right", valign = "top" }
        }, swipe_up = "#", popup = { "H" } })),
        key(merge(S.mantle, key { click = "j", label_symbol = {
          { text = { "(" }, align = "right", valign = "top" }
        }, swipe_up = "(", popup = { "J" } })),
        key(merge(S.mantle, key { click = "k", label_symbol = {
          { text = { ")" }, align = "right", valign = "top" }
        }, swipe_up = ")", popup = { "K" } })),
        key(merge(S.mantle, key { click = "l", label_symbol = {
          { text = { "@" }, align = "right", valign = "top" }
       }, swipe_up = "@", popup = { "L" } })),
        key { spacer = true, width = 0.05 },
      },
    },
-- z-m row
    row {
      height = m.rows.letter,
      keys = {
        key(merge(S.shift, key { click = "Shift", double_click = "CapsLock", label_symbol = { { text = "ic@keyboard_caps" } }, width = 0.15 })),
        key(merge(S.crust, key { click = "z", label_symbol = {
          { text = { "~" }, align = "right", valign = "top" }
        }, swipe_up = "~", popup = { "Z" } })),
        key(merge(S.crust, key { click = "x", label_symbol = {
          { text = { "+" }, align = "right", valign = "top" }
        }, swipe_up = "+", swipe_down = "Cut", popup = { "X" } })),
        key(merge(S.crust, key { click = "c", label_symbol = {
          { text = { "[" }, align = "right", valign = "top" }
        }, swipe_up = "[", swipe_down = "Copy", popup = { "C" } })),
        key(merge(S.crust, key { click = "v", label_symbol = {
          { text = { "]" }, align = "right", valign = "top" }
        }, swipe_up = "]", swipe_down = "Paste", popup = { "V", "WindowClipboard"} })),
        key(merge(S.crust, key { click = "b", label_symbol = {
          { text = { "&" }, align = "right", valign = "top" }
        }, swipe_up = "&", popup = { "B", "ZiTools" } })),
        key(merge(S.crust, key { click = "n", label_symbol = {
          { text = { "%" }, align = "right", valign = "top" }
        }, swipe_up = "%", swipe_down = "Page_Down", popup = { "N" } })),
        key(merge(S.crust, key { click = "m", label_symbol = {
          { text = { "_" }, align = "right", valign = "top" }
        }, swipe_up = "_", popup = { "M" } })),
        key(merge(S.backspace, key { click = "BackSpace", swipe_up = "ClearAll", swipe_down = "Escape", width = 0.15 })),
      },
    },

    -- bottom row
    row {
      height = m.rows.bottom,
      keys = {
        key(merge(S.symbol, key {
          label = { { text = "ic@symbol" } },
          click = "LiquidTabs",
          swipe_up = "LiquidAscii",
          popup = { "LiquidAscii", "LiquidHistory", "ThemeReload", "Deploy" },
          width = 0.15,
        })),
        key(merge(S.slash, key {
          label = { { text = "ic@numeric" } },
          click = "KeyboardNumber",
          label_symbol = { { text = "'", bold = true, scale = 1.5 } },
          swipe_up = "'",
          hint = { { text = "ic@palette_swatch_outline" } },
          swipe_down = "ThemeList",
        })),
        key(merge(S.punct, key {
          label = { { text = "，" } },
          click = ",",
          label_symbol = { { text = "\"" } },
          swipe_up = "\"",
          hint = { { text = "ic@list_box_outline" } },
          swipe_down = "SchemeList",
          key_text_offset_y = -5,
        })),
        key(merge(S.space, key {
          label = { { text = "" } },
          click = "Space",
          long_click = "VoiceAssist",
          swipe_down = "LiquidAscii",
          width = 0.3,
        })),
        key(merge(S.punct, key {
          label = { { text = "。" } },
          click = ".",
          label_symbol = { { text = "?" } },
          swipe_up = "?",
          hint = { { text = "ic@lightbulb_outline" } },
          swipe_down = "HideSymbols",
          swipe_left = "HintSwitch",
          key_text_offset_y = -5,
        })),
        key(merge(S.switch, key {
          click = "ModeSwitch",
          label_symbol = { { text = "ic@keyboard_settings_outline" } },
          popup = { "KeyboardNumber", "LiquidAscii", "KeyboardDefault" },
          hint = { { text = "ic@web" } },
          swipe_down = "IMESwitch",
        })),
        key(merge(S.enter, key {
          label = { { text = "enter_labels" } },
          click = "Enter",
          width = 0.15,
        })),
      },
    },
  },
}
