return {
  src = 'https://github.com/nvim-mini/mini.ai',
  config = function()
    local ai = require('mini.ai')
    ai.setup()
  end
}
