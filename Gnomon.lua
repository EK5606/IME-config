local font_combo = {
  "LXGWZhenKaiSlabGB-Regular.ttf",   -- 主字体：中文 + 拉丁
  "OpenMoji-color-colr0_svg.ttf",    -- emoji
  "CarlsonFont.ttf",                 -- 私有区图标字形（\u{F83B} 之类）
  "SourceHanSansSC-Regular.otf",     -- 思源：覆盖生僻字
  "PlangothicP1-Regular.otf",        -- 遍黑：超大字集
  "PlangothicP2-Regular.otf",        -- 遍黑：续
}

local C = safe_require("gnomon.colors.gnomon")
local METRICS = safe_require("metrics")

-- 当前主题的几何定义；metrics 用同一份，style 也直接引用
local GEO = {
  columns = 10,
  letter_rows = 3,
  horizontal_gap = 4,
  vertical_gap = 6,
  keyboard_padding = 3,
  keyboard_padding_top = 4,
  letter_ratio = 4 / 3,
}

local m = METRICS.use({ model = METRICS.DEFAULT_MODEL, geometry = GEO })

local theme = theme {
  name = "Gnomon",
  version = "0.1",
  author = "Gnomon",

  style = style {
    keyboard_height = m.keyboard_height,    -- 由 metrics 按普通字母键高度锚定
    keyboard_height_land = 158,             -- 横屏键盘高度
    horizontal_gap = GEO.horizontal_gap,    -- 键间横向间距
    vertical_gap = GEO.vertical_gap,        -- 行间纵向间距
    round_corner = 10,                      -- 按键圆角：Gboard 的大圆角
    key_border = 0,                         -- 不画按键描边，靠底色区分
    key_shadow_radius = 0.0,                -- 无阴影：Material 3 是纯平面
    key_shadow_direction = { "down" },      -- 半径 0 时无效果，保留以便你要阴影时改半径
    keyboard_padding = GEO.keyboard_padding,       -- 键盘左右内边距
    keyboard_padding_top = GEO.keyboard_padding_top, -- 顶部内边距（键盘与候选栏之间）
    keyboard_padding_bottom = 10,           -- 底部内边距（留给手势条）
    keyboard_padding_land = 40,             -- 横屏左右内边距
    keyboard_padding_land_bottom = 0,
    content_padding = 0,                    -- 面板内容上下内缩（用图片背景时才需要）

    -- 候选栏：Gboard 的候选是一行文字，选中项是浅蓝色药丸
    candidate_view_height = 34,
    candidate_padding = 4,
    candidate_spacing = 1.0,
    candidate_text_vertical_bias = 1.0,
    candidate_border = 0,
    candidate_border_round = 0,
    candidate_corner_radius = 0,
    comment_height = 0,                     -- 不占位显示注释
    comment_vertical_bias = 0.0,
    comment_position = "OVERLAY",           -- 注释叠在候选上（占 0 高度）
    candidate_label = false,                -- 候选不显示序号（Gboard 没有 12345）

    -- 按键气泡 / 长按弹窗
    popup_bottom_margin = 68,
    popup_width = 48,
    popup_height = 50,
    popup_key_height = 52,

    -- 侧栏（T9 / 14 键 / 18 键）：跟随按键圆角
    sidebar_round_corner = -1,

    -- 回车标签：全部走图标（配合 enter_label_mode = 3）
    enter_label_mode = 3,
    enter_labels = {
      go = "ic@web",
      done = "ic@keyboard_return",
      next = "ic@keyboard_return",
      pre = "ic@keyboard_return",
      search = "ic@magnify",
      send = "ic@keyboard_return",
      default = "ic@keyboard_return",
    },

    auto_caps = false,
    reset_ascii_mode_on_focus_change = false,

    -- 字体：当前版本只认 font_list + 各项字号（逐项字体数组已废弃）
    fonts = {
      font_list = font_combo,
      candidate_size = 18,
      comment_size = 9,
      key_size = 22,
      key_long_size = 15,
      label_size = 22,
      symbol_size = 8,
      hint_size = 10,
      popup_size = 18,
      sidebar_size = 19,            -- 侧栏字号（与其它主题统一）
      clipboard_size = 13,
      clipboard_category_size = 14,
      liquid_tabs_size = 14,
    },
  },

  -- ======================================================================
  -- 配色（每个 scheme 一张独立的表，不能复用同一张表两次）
  -- ======================================================================
  preset_color_schemes = {
    scheme("default", C.dark),
    scheme("Gnomon Light", C.light),
  },

  -- ======================================================================
  -- 预编辑（拼音输入中那行字母）
  -- ======================================================================
  preedit = preedit {
    horizontal_padding = 8,
    top_end_radius = 5,
    alpha = 0.8,
    foreground = {
      font_size = 16,
    },
  },

  -- ======================================================================
  -- 悬浮窗（剪贴板、编辑器等弹出面板）
  -- ======================================================================
  window = window {
    insets = { vertical = 4, horizontal = 6 },
    item_padding = { horizontal = 6 },
    min_width = 0,
    corner_radius = 12,
    border = 0,
    shadow = 8,
    alpha = 1.0,
    foreground = {
      label_font_size = 16,
      text_font_size = 18,
      comment_font_size = 12,
    },
  },

  -- ======================================================================
  -- 候选栏两侧的导航按钮
  -- ======================================================================
  candidates_tool = {
    nav_width = 41,
    background = "back_color",
    buttons = {
      { action = "Up",              foreground = { style = "ic@arrow_up_bold",   font_size = 12, padding = 2, normal = "text_color" } },
      { action = "Down",            foreground = { style = "ic@arrow_down_bold", font_size = 12, padding = 2, normal = "text_color" } },
      { action = "BackSpace",       foreground = { style = "ic@backspace_outline", font_size = 12, padding = 2, normal = "text_color" } },
      { action = "CommitScriptText", foreground = { style = "ic@keyboard_return", font_size = 12, padding = 2, normal = "text_color" } },
    },
    -- 候选长按弹窗
    popup_width = 60,
    popup_text_size = 18,
    popup_text_color = "text_color",
    popup_background_color = "back_color",
    popup = {
      { action = "CandPin",    label = "置顶" },
      { action = "CandDelete", label = "删除" },
    },
    -- 已置顶词条换一套弹窗
    popup_by_type = {
      pinned = {
        popup_width = 100,
        popup = {
          { action = "CandPin",    label = "取消置顶" },
          { action = "CandUp",     label = "前移该词" },
          { action = "CandDown",   label = "后移该词" },
          { action = "CandDelete", label = "删除该词" },
        },
      },
    },
  },

  -- ======================================================================
  -- 顶部工具栏
  -- ======================================================================
  tool_bar = toolbar {
    back_style = "ic@chevron_triple_left",
    primary_button = {
      action = "KeyboardSettings",
      background = {
        type = "circle",
        corner_radius = 10,
        highlight = "hilited_candidate_button_color",
        normal = "none",
        vertical_inset = 4,
        horizontal_inset = 0,
      },
      foreground = {
        font_size = 18,
        padding = 2,
        normal = "text_color",
        style = "ic@cogs",
      },
    },
    buttons = {
      { action = "HideKeyboard",   foreground = { font_size = 18, padding = 2, normal = "text_color", style = "ic@keyboard_close" } },
      { action = "VoiceSwitch",    foreground = { font_size = 18, padding = 2, normal = "text_color", option_styles = { "ic@microphone", "ic@stop_circle" } } },
      { action = "SymbolLayer",  foreground = { font_size = 18, padding = 2, normal = "text_color", style = "ic@symbol" } },
      { action = "WindowClipboard", foreground = { font_size = 18, padding = 2, normal = "text_color", style = "ic@clipboard_list_outline" } },
      { action = "KeyboardEditor", foreground = { font_size = 18, padding = 2, normal = "text_color", style = "ic@cursor_move" } },
      { action = "Redo",           foreground = { font_size = 18, padding = 2, normal = "text_color", style = "ic@rotate_right" } },
      { action = "Undo",           foreground = { font_size = 18, padding = 2, normal = "text_color", style = "ic@rotate_left" } },
      { action = "FloatingSwitch", foreground = { font_size = 18, padding = 2, normal = "text_color", option_styles = { "ic@dock_window", "ic@keyboard_outline" } } },
      { action = "OneHandSwitch",  foreground = { font_size = 18, padding = 2, normal = "text_color", option_styles = { "ic@keyboard_variant", "ic@keyboard_outline" } } },
    },
  },

  -- ======================================================================
  -- 预设按键：
  -- ======================================================================
  preset_keys = safe_require("gnomon.preset_keys"),

  -- ======================================================================
  -- 键盘列表：
  -- ======================================================================
  preset_keyboards = {
    default = safe_require("gnomon.layouts.qwerty26"),
    number = safe_require("gnomon.layouts.number"),
  },

  -- ======================================================================
  -- 液态键盘（符号 / emoji / 历史 / 剪贴板等面板）
  -- ======================================================================
  liquid_keyboard = safe_require("gnomon.liquid_keyboard"),
}

return theme
