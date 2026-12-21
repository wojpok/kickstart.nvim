local function shift_with_cursor(keys)
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    local indent_before = #vim.api.nvim_get_current_line():match('^%s*')
    vim.cmd.normal { args = { vim.v.count1 .. keys }, bang = true }
    local line = vim.api.nvim_buf_get_lines(0, row - 1, row, false)[1]
    local indent_change = #line:match('^%s*') - indent_before
    vim.api.nvim_win_set_cursor(0, { row, math.max(0, col + indent_change) })
end

vim.keymap.set('n', '>>', function() shift_with_cursor('>>') end, { desc = 'Indent and follow text' })
vim.keymap.set('n', '<<', function() shift_with_cursor('<<') end, { desc = 'Unindent and follow text' })

vim.keymap.set('x', '>', function() shift_with_cursor('>') end, { desc = 'Indent selection and follow text' })
vim.keymap.set('x', '<', function() shift_with_cursor('<') end, { desc = 'Unindent selection and follow text' })
