local ok, render_markdown = pcall(require, 'render-markdown')
if not ok then return end

render_markdown.setup({})

vim.keymap.set('n', '<leader>mr', function()
  render_markdown.buf_toggle()
end, { desc = 'Toggle markdown render for buffer' })
