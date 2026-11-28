local profiles = {
  { key = "d", name = "Default", options = {} },
  {
    key = "f",
    name = "Faster",
    options = { stiffness = 0.8, trailing_stiffness = 0.5, distance_stop_animating = 0.5 },
  },
  {
    key = "s",
    name = "Smooth cursor without smear",
    options = {
      stiffness = 0.5,
      trailing_stiffness = 0.49,
      never_draw_over_target = false,
      matrix_pixel_threshold = 0.5,
    },
  },
  {
    key = "a",
    name = "Smooth caret",
    options = {
      vertical_bar_cursor = true,
      vertical_bar_cursor_insert_mode = true,
      stiffness = 0.5,
      trailing_stiffness = 0.5,
    },
  },
  {
    key = "h",
    name = "Fire hazard",
    options = {
      cursor_color = "#ff4000",
      particles_enabled = true,
      particle_max_num = 200,
      stiffness = 0.5,
      trailing_stiffness = 0.2,
      trailing_exponent = 5,
      damping = 0.6,
      gradient_exponent = 0,
    },
  },
}

-- Save the plugin's initial settings so switching profiles never mixes their options.
local defaults
local function apply_profile(profile)
  local smear = require("smear_cursor")
  if not defaults then
    defaults = {}
    for _, preset in ipairs(profiles) do
      for key in pairs(preset.options) do
        defaults[key] = { value = smear[key] }
      end
    end
  end

  for key, default in pairs(defaults) do
    local value = profile.options[key]
    if value == nil then
      value = default.value
    end
    smear[key] = value
  end
end

local keys = {
  {
    "<leader>uMt",
    function()
      local smear = require("smear_cursor")
      smear.enabled = not smear.enabled
      vim.notify("Smear cursor " .. (smear.enabled and "enabled" or "disabled"))
    end,
    desc = "Toggle smear cursor",
  },
  {
    "<leader>uMc",
    function()
      vim.ui.select(profiles, {
        prompt = "Smear cursor animation",
        format_item = function(profile)
          return profile.name
        end,
      }, function(profile)
        if profile then
          apply_profile(profile)
        end
      end)
    end,
    desc = "Choose profile",
  },
}

for _, profile in ipairs(profiles) do
  keys[#keys + 1] = {
    "<leader>uM" .. profile.key,
    function()
      apply_profile(profile)
    end,
    desc = profile.name,
  }
end

return {
  "sphamba/smear-cursor.nvim",
  keys = keys,
}
