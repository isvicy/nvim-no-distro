return {
  {
    'stevearc/conform.nvim',
    event = { 'BufWritePre' },
    cmd = { 'ConformInfo' },
    keys = {
      {
        '<leader>fm',
        function()
          require('conform').format({ async = true, lsp_format = 'fallback' })
        end,
        mode = 'n',
        desc = '[F]ormat buffer',
      },
    },
    opts = {
      notify_on_error = true,
      formatters = {
        shfmt = {
          args = { '-i', '2', '-ci' },
        },
        deno_fmt = {
          args = { 'fmt', '-', '--ext=md', '--prose-wrap=always', '--line-width=120' },
        },
      },
      formatters_by_ft = {
        lua = { 'stylua' },
        go = { 'gofumpt', 'goimports' },
        rust = { 'rustfmt' },
        c = { 'clang-format' },
        cpp = { 'clang-format' },
        zig = { 'zigfmt' },
        javascript = { 'biome' },
        javascriptreact = { 'biome' },
        typescript = { 'biome' },
        typescriptreact = { 'biome' },
        json = { 'biome' },
        jsonc = { 'biome' },
        css = { 'biome' },
        nix = { 'alejandra' },
        yaml = { 'yq' },
        python = { 'black', 'isort' },
        html = { 'htmlbeautifier' },
        markdown = { 'deno_fmt' },
        sh = { 'shfmt', 'shellcheck' },
        zsh = { 'shfmt', 'shellcheck' },
        terraform = { 'terraform_fmt' },
        toml = { 'tombi' },
        proto = { 'buf' },
      },
    },
  },
}
