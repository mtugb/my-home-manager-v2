require("config.lazy")

vim.lsp.config('nixd', {
  cmd = { 'nixd' },
  filetypes = { 'nix' },
  root_markers = { 'flake.nix', '.git' },
  settings = {
    nixd = {
      nixpkgs = {
        expr = 'import <nixpkgs> {}',
      },
      options = {
        ['home-manager'] = {
          expr =
          '(import <home-manager/modules> { configuration = ~/.config/home-manager/home.nix; pkgs = import <nixpkgs> {}; }).options',
        },
      },
      formatting = { command = { 'nixfmt' } },
    },
  },
})
vim.lsp.enable('nixd')

vim.lsp.config('lua_ls', {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
  root_markers = { '.luarc.json', '.git' },
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      workspace = {
        checkThirdParty = false,
        library = { vim.env.VIMRUNTIME },
      },
      format = {
        enable = true,
        defaultConfig = {
          indent_style = 'space',
          indent_size = '2', -- 数値ではなく文字列で書く
        },
      },
    },
  },
})
vim.lsp.enable('lua_ls')

vim.lsp.config('clangd', {
  cmd = { 'clangd' },
  filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda' },
  root_markers = { 'compile_commands.json', 'compile_flags.txt', '.clangd', '.git' },
})
vim.lsp.enable('clangd')

vim.lsp.config('tombi', {
  cmd = { 'tombi', 'lsp' },
  filetypes = { 'toml' },
  root_markers = { 'tombi.toml', 'pyproject.toml', '.git' },
})
vim.lsp.enable('tombi')

-- jdtls-nvimプラグインがconfigと同等のことをしてくっれる
vim.lsp.enable("jdtls")


vim.lsp.config('texlab', {
  cmd = { 'texlab' },
  filetypes = { 'tex', 'plaintex', 'bib' },
  root_markers = { '.git', '.latexmkrc', 'latexmkrc', '.texlabroot', 'texlabroot', 'Tectonic.toml' },
  settings = {
    texlab = {
      latexFormatter = 'tex-fmt',
    }
  }
})
vim.lsp.enable('texlab')

vim.lsp.config('ruff', {
  ---@type vim.lsp.Config
  cmd = { 'ruff', 'server' },
  filetypes = { 'python' },
  root_markers = { 'pyproject.toml', 'ruff.toml', '.ruff.toml', '.git' },
  settings = {},
})
vim.lsp.enable('ruff')

vim.lsp.config('pyright', {
  ---@type vim.lsp.Config
  cmd = { 'pyright-langserver', '--stdio' },
  filetypes = { 'python' },
  root_markers = {
    'pyrightconfig.json',
    'pyproject.toml',
    'setup.py',
    'setup.cfg',
    'requirements.txt',
    'Pipfile',
    '.git',
  },
  settings = {
    python = {
      analysis = {
        typeCheckingMode = "off",
        diagnosticMode = "openFilesOnly",
      },
    },
  },
})
vim.lsp.enable('pyright')

-- エラーや警告を行末に表示する（0.11から既定でオフになった）
vim.diagnostic.config({ virtual_text = true })

-- イベントリスナ(=autocmd)
vim.api.nvim_create_autocmd('FileType', { -- どのイベントで
  pattern = 'lua',                        -- どの対象のときに
  callback = function()                   -- 何をするか
    vim.bo.shiftwidth = 2
    vim.bo.expandtab = true
    vim.bo.tabstop = 2
    vim.bo.softtabstop = 2
  end,
})

vim.api.nvim_create_autocmd('FileType', { -- どのイベントで
  pattern = 'c',                          -- どの対象のときに
  callback = function()                   -- 何をするか
    vim.bo.shiftwidth = 2
    vim.bo.expandtab = true
    vim.bo.tabstop = 2
    vim.bo.softtabstop = 2
  end,
})



-- 自分用キーバインド設定
vim.keymap.set('n', '<leader>f', vim.lsp.buf.format, { desc = 'LSPで整形' })


-- 自動でやってくれるみたい。だからこれはいらない
-- vim.g.clipboard = {
--   name = 'winclip',
--   copy = {
--     ['+'] = { 'clip.exe' },
--   },
--   paste = {
--     ['+'] = { 'powershell.exe -NoProfile -Command "Get-Clipboard"' },
--   },
-- }

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })

vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = '詳細なエラーの内容をフローティングでチェック' })
vim.keymap.set('n', '<leader>-', '<cmd>Oil<CR>', { desc = 'Oil viewを開くぜ' })
