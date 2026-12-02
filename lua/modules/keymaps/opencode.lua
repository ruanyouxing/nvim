require('which-key').add {
  {
    '<M-o>a',
    function()
      require('opencode').ask '@this: '
    end,
    desc = 'Ask this',
  },
  {
    '<M-o><leader>',
    function()
      require('opencode').ask '@buffer: '
    end,
    desc = 'Ask current buffer',
  },
  {
    '<M-o>b',
    function()
      require('opencode').ask '@buffers: '
    end,
    desc = 'Open buffers',
  },
  {
    '<M-o>c',
    function()
      require('opencode').command()
    end,
    desc = 'Run registered command',
  },
  {
    '<M-o>s',
    function()
      require('opencode').select()
    end,
    desc = 'Select',
  },
  {
    '<M-o>p',
    function()
      local actions = require 'snacks.picker.actions'
      local picker = Snacks.picker.get()[1]
      if picker then
        actions.opencode_send(picker)
      else
        require('opencode').prompt()
      end
    end,
    desc = 'Prompt',
  },
  {
    '<M-o>t',
    function()
      require('snacks.terminal').toggle('opencode', {
        win = {
          position = 'right',
          enter = false,
        },
      })
    end,
    desc = 'Terminal',
  },
}
