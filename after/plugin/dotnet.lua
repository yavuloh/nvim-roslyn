
require('roslyn').setup({
  filewatching = 'off', -- "auto" | "roslyn" | "off"
  ignore_target = function(target)
    return target:match("%.slnx$") ~= nil
  end,
  broad_search = false,
  lock_target = false,
  extensions = {
  }
})
