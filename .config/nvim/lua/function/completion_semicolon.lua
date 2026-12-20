local M = {}

function M.transform(ctx, items)
    local bufnr = ctx.bufnr
    if vim.bo[bufnr].filetype ~= 'c' and vim.bo[bufnr].filetype ~= 'cpp' then
        return items
    end
    local row, col = ctx.cursor[1] - 1, ctx.cursor[2]
    local before, after = ctx.line:sub(1, col), ctx.line:sub(col + 1)
    if not after:match('^%s*$') then return items end
    local prefix = before:gsub('[%w_]+$', '')
    if not prefix:match('^%s*$') and not prefix:match('^%s*return%s+$') then
        return items
    end

    -- Without a syntax tree, leave completion unchanged rather than guess.
    local ok, node = pcall(vim.treesitter.get_node, {
        bufnr = bufnr, pos = { row, math.max(0, col - 1) },
    })
    if not ok then return items end
    local in_body = false
    while node do
        local kind = node:type()
        if kind == 'argument_list' or kind == 'parameter_list'
            or kind == 'condition_clause' or kind == 'parenthesized_expression'
            or kind == 'comment' or kind == 'string_literal' then
            return items
        end
        if kind == 'compound_statement' then
            in_body = true
            break
        end
        node = node:parent()
    end
    if not in_body then return items end

    local kinds = vim.lsp.protocol.CompletionItemKind
    for _, item in ipairs(items) do
        if item.kind == kinds.Function or item.kind == kinds.Method then
            local text = item.textEdit and item.textEdit.newText or item.insertText
            if text and (text:match('%)$') or text:match('%)%$0$')) then
                -- Keep a final snippet tabstop after the semicolon.
                text = text:gsub('%)%$0$', ');$0')
                if text:sub(-1) == ')' then text = text .. ';' end
                if item.textEdit then item.textEdit.newText = text
                else item.insertText = text end
            end
        end
    end
    return items
end

return M
