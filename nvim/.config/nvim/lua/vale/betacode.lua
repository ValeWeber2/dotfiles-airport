local replacements = {
    ["%%a"] = "ä",
    ["%%A"] = "Ä",
    ["%%o"] = "ö",
    ["%%O"] = "Ö",
    ["%%u"] = "ü",
    ["%%U"] = "Ü",
    ["%%s"] = "ß",
    ["%%S"] = "ẞ",
}

local function beta_replace(start_line, end_line)
    local buf = vim.api.nvim_get_current_buf()
    local lines = vim.api.nvim_buf_get_lines(buf, start_line, end_line, false)

    for i, line in ipairs(lines) do
        for beta, char in pairs(replacements) do
            line = line:gsub(beta, char)
        end
        lines[i] = line
    end

    vim.api.nvim_buf_set_lines(buf, start_line, end_line, false, lines)
end

vim.api.nvim_create_user_command("Beta", function(opts)
    if opts.range == 0 then
        beta_replace(0, -1)
    else
        beta_replace(opts.line1 - 1, opts.line2)
    end
end, {
        range = true,
        desc = "Replace betacode sequences with other characters"
    }
)
