local M = {}

-- 默认机型：不传 model 时使用
M.DEFAULT_MODEL = "Mi 10"

-- 已知机型表：key 是手机型号
-- density_dpi 是 Android 的逻辑密度（wm density），不是物理 PPI
M.DEVICES = {
  ["Mi 10"] = { width_px = 1080, height_px = 2340, density_dpi = 440 },
  ["Mi 13"] = { width_px = 1080, height_px = 2400, density_dpi = 440 },
  -- ["Other Model"] = { width_px = ..., height_px = ..., density_dpi = ... },
}

-- 26 键（带数字行）的固定几何，直接写在这里
local GEOMETRY = {
  columns = 10,
  letter_rows = 3,
  horizontal_gap = 4,
  vertical_gap = 4,
  keyboard_padding = 4,
  keyboard_padding_top = 4,
}

-- 这里唯一值得作为可调参数暴露的就是字母键长宽比
M.LETTER_RATIO = 3 / 2 -- 高 : 宽

-- 输入：
--   model        机型名，查 DEVICES
--   width_dp     直接给屏幕宽度（dp），优先级最高
--   width_px     屏幕像素宽（需要同时给 density_dpi）
--   density_dpi  Android 逻辑密度（不是物理 ppi）
--   letter_ratio 覆盖默认字母键长宽比
-- 不传或查不到时使用 DEFAULT_MODEL。
-- 返回：普通字母键高度 key_height，以及由它锚定出的 keyboard_height / 行高权重
function M.resolve(opts)
  opts = opts or {}

  local model = opts.model or M.DEFAULT_MODEL
  local d = M.DEVICES[model]

  if not d then
    if opts.width_px and opts.density_dpi then
      d = { width_px = opts.width_px, height_px = opts.height_px, density_dpi = opts.density_dpi }
    else
      d = M.DEVICES[M.DEFAULT_MODEL]
    end
  end

  local width_dp = opts.width_dp or (d.width_px * 160 / d.density_dpi)
  local side_padding = GEOMETRY.keyboard_padding
  local gx = GEOMETRY.horizontal_gap
  local gy = GEOMETRY.vertical_gap
  local top_pad = GEOMETRY.keyboard_padding_top
  local columns = GEOMETRY.columns
  local letter_ratio = opts.letter_ratio or M.LETTER_RATIO

  local keyboard_width = width_dp - 2 * side_padding
  local cell_width = keyboard_width / columns
  local key_width = cell_width - gx

  -- 普通字母键的视觉高度：先算出它，再用它锚定整个键盘
  local key_height = key_width * letter_ratio
  local number_height = key_width -- 数字键正方形
  local bottom_height = key_height

  -- 单元格高度：包含按键上下各一半的 vertical_gap / padding
  local number_cell = number_height + math.max(top_pad, gy / 2) + gy / 2
  local letter_cell = key_height + gy
  local bottom_cell = bottom_height + gy / 2

  local total_cell = number_cell + GEOMETRY.letter_rows * letter_cell + bottom_cell
  local keyboard_height = math.floor(total_cell + 0.5)

  local result = {
    device = model,
    width_dp = width_dp,
    keyboard_width = keyboard_width,
    cell_width = cell_width,
    key_width = key_width,
    key_height = key_height, -- 26 键英文普通键的高度（dp）
    keyboard_height = keyboard_height,

    -- style 侧直接使用的几何值
    columns = columns,
    letter_rows = GEOMETRY.letter_rows,
    letter_ratio = letter_ratio,
    horizontal_gap = gx,
    vertical_gap = gy,
    keyboard_padding = side_padding,
    keyboard_padding_top = top_pad,

    rows = {
      number = number_cell / total_cell,
      letter = letter_cell / total_cell,
      bottom = bottom_cell / total_cell,
    },
    key = {
      width = key_width,
      letter_height = key_height,
      number_height = number_height,
      bottom_height = bottom_height,
    },
  }

  M.current = result
  return result
end

-- 主题入口调用一次；布局模块通过 M.current 取同一份结果
function M.use(opts)
  return M.resolve(opts)
end

M.current = M.resolve({ model = M.DEFAULT_MODEL })

return M
