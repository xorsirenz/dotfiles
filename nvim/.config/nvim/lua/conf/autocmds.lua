local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- tmux window rename
local TmuxGroup = augroup("TmuxRenameStatus", { clear = true })

autocmd({ "BufEnter", "VimLeavePre" }, {
    group = TmuxGroup,
    callback = function(args)
        if args.event == "BufEnter" then
            local filename = vim.fn.expand("%:t")
            vim.fn.jobstart({ "tmux", "rename-window", filename }, { detach = true })
        elseif args.event == "VimLeavePre" then
            vim.fn.jobstart({ "tmux", "set-window-option", "automatic-rename" }, { detach = true })
        end
    end,
})

-- command line height toggle
local CmdLineToggle = augroup("CmdLineToggle", { clear = true })

autocmd("CmdlineEnter", {
    group = CmdLineToggle,
    callback = function()
        vim.opt.cmdheight = 1
    end,
})

autocmd("CmdlineLeave", {
    group = CmdLineToggle,
    callback = function()
        vim.opt.cmdheight = 0
    end,

})
-- highlight yanked text
local YankText = augroup("YankText", { clear = true })

autocmd("TextYankPost", {
    group = YankText,
    pattern = "*",
    callback = function()
        vim.highlight.on_yank({ timeout = 50 })
    end,
})
