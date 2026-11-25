return {
  'saghen/blink.cmp',
  version = '1.*',
  opts = {
    sources = {
      -- 基本はファイル内の単語なし
      default = { 'lsp', 'path', 'snippets' },
      per_filetype = {
        -- 必要になったらここに足していく
        -- markdown = { inherit_defaults = true, 'buffer' },
      },
    },
  }
}
