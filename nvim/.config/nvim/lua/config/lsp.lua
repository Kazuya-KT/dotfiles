-- Lua Language Server を有効化
-- 設定は lsp/lua_ls.lua に記述
vim.lsp.enable('lua_ls')

-- Laravel
vim.lsp.enable('laravel-lsp')

-- terraform
vim.lsp.enable('terraform-ls')

-- PHP Language Server を有効化
-- 設定は lsp/intelephense.lua に記述
vim.lsp.enable('intelephense')

vim.lsp.codelens.enable(true)

-- LSP のキーマップ
-- grn / gra / grr / gri / K は Neovim 0.11 の組み込みマッピングを使う
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local opts = { buffer = args.buf, silent = true }

    -- 定義ジャンプ（戻るのは <C-o>）
    vim.keymap.set('n', 'gd', function()
      vim.lsp.buf.definition({
        on_list = function(list)
          local items = list.items
          local row = vim.api.nvim_win_get_cursor(0)[1]
          if #items == 1 and items[1].filename == vim.api.nvim_buf_get_name(0) and items[1].lnum == row then
            vim.lsp.buf.references()
          elseif #items == 1 then
            vim.cmd("normal! m'")
            vim.cmd.edit(vim.fn.fnameescape(items[1].filename))
            vim.api.nvim_win_set_cursor(0, { items[1].lnum, items[1].col - 1 })
          else
            vim.fn.setqflist({}, ' ', list)
            vim.cmd('botright copen')
          end
        end,
      })
    end, opts)
    -- 型定義へジャンプ
    vim.keymap.set('n', 'gD', vim.lsp.buf.type_definition, opts)
    -- 定義を分割ウィンドウで開く
    vim.keymap.set('n', '<leader>gd', function()
      vim.cmd('vsplit')
      vim.lsp.buf.definition()
    end, opts)
    -- 診断
    vim.keymap.set('n', '[d', function() vim.diagnostic.jump({ count = -1 }) end, opts)
    vim.keymap.set('n', ']d', function() vim.diagnostic.jump({ count = 1 }) end, opts)
    vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, opts)
  end,
})
