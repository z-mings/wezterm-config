local wezterm = require('wezterm')
local mux = wezterm.mux

local M = {}

M.setup = function()
   wezterm.on('gui-startup', function(cmd)
      local _, _, window = mux.spawn_window(cmd or {})
      local gui_window = window:gui_window()
      
      -- 设置窗口大小为指定尺寸（宽度，高度）
      gui_window:set_inner_size(1600, 1200)  -- 宽度1200像素，高度800像素
      
      -- 可选：将窗口居中显示
      gui_window:set_position(800, 600)  -- 设置窗口位置（x, y坐标）
   end)
end

return M