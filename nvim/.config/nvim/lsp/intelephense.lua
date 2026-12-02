return {
  cmd = { 'intelephense', '--stdio' },
  filetypes = { 'php' },
  -- composer.json を .git より優先する。
  -- モノレポで Laravel ディレクトリを
  -- ルートにするため
  root_markers = { 'composer.json', '.git' },
  on_attach = function(client)
    vim.defer_fn(function()
      vim.lsp.handlers['workspace/codeLens/refresh'](nil, nil, { client_id = client.id })
    end, 1500)
  end,
  settings = {
    intelephense = {
      files = {
        -- デフォルトは 1MB。laravel-ide-helper の _ide_helper.php が
        -- 1MB を超えるとインデックスされず Facade の定義ジャンプが効かない
        maxSize = 5000000,
        exclude = {
          '**/.git/**',
          '**/node_modules/**',
          '**/vendor/**/{Tests,tests}/**',
          '**/storage/framework/**',
          '**/bootstrap/cache/**',
          '**/public/build/**',
        },
      },
      environment = {
        phpVersion = '8.2.0',
      },
      codeLens = {
        references = { enable = true },
        implementations = { enable = true },
        usages = { enable = true },
        overrides = { enable = true },
        parent = { enable = true },
      },
    },
  },
}
