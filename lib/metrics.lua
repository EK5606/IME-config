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

-- 默认几何；主题入口可以传 opts.geometry 覆盖
M.GEOMETRY = {
  columns = 10,
  letter_rows = 3,
  horizontal_gap = 4,
  vertical_gap = 6,
  keyboard_padding = 3,
  keyboard_padding_top = 4,
  letter_ratio = 4 / 3, -- 高 : 宽
}

-- 输入：
--   model        机型名，查 DEVICES
--   width_dp     直接给屏幕宽度（dp），优先级最高
--   width_px     屏幕像素宽（需要同时给 density_dpi）
--   density_dpi  Android 逻辑密度（不是物理 ppi）
-- 不传或查不到时使用 DEFAULT_MODEL。
-- 返回：普通字母键高度 key_height，以及由它锚定出的 keyboard_height / 行高权重
function M.resolve(opts)
  opts = opts or {}
  local g = opts.geometry or M.GEOMETRY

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
  local side_padding = opts.keyboard_padding or g.keyboard_padding
  local gx = opts.horizontal_gap or g.horizontal_gap
  local gy = opts.vertical_gap or g.vertical_gap
  local top_pad = opts.keyboard_padding_top or g.keyboard_padding_top
  local columns = opts.columns or g.columns
  local letter_ratio = opts.letter_ratio or g.letter_ratio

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

  local total_cell = number_cell + g.letter_rows * letter_cell + bottom_cell
  local keyboard_height = math.floor(total_cell + 0.5)

  local result = {
    device = model,
    width_dp = width_dp,
    keyboard_width = keyboard_width,
    cell_width = cell_width,
    key_width = key_width,
    key_height = key_height, -- 26 键英文普通键的高度（dp）
    keyboard_height = keyboard_height,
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
