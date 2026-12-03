vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

map("n", "Q", "<nop>")
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })

map("n", "<leader>pq", "<cmd>q<CR>", { desc = "Quit" })
map("n", "<leader><leader>", "<cmd>source %<CR>", { desc = "Source current file" })

map("n", "J", "mzJ`z")
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

map("n", "<C-k>", "<cmd>cnext<CR>zz", { desc = "Next quickfix item" })
map("n", "<C-j>", "<cmd>cprev<CR>zz", { desc = "Previous quickfix item" })

map("n", "<leader>k", "<cmd>lnext<CR>zz", { desc = "Next location item" })
map("n", "<leader>j", "<cmd>lprev<CR>zz", { desc = "Previous location item" })

map("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word under cursor" })

map("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true, desc = "Make file executable" })
map("n", "<leader>pw", "<cmd>set wrap!<CR>", { desc = "Toggle line wrapping" })
map("n", "<leader>jq", ":%!jq .<CR>", { desc = "Format JSON" })

map("n", "<leader>cc", "<cmd>Compile<CR>", { desc = "Compile" })
map("n", "<leader>cr", "<cmd>Recompile<CR>", { desc = "Recompile" })

map("n", "<leader>gee", "oif err != nil {<CR>}<Esc>Oreturn err<Esc>", { desc = "Insert Go error check" })
map("n", "<leader>zee", "opub fn main() !void {<CR>}<Esc>O", { desc = "Insert Zig main function" })

map("n", "<leader>r", "<cmd>RangerOpenCurrentDir<CR>", { desc = "Open Ranger" })
map("n", "<leader>lp", "<cmd>LivePreview start<CR>", { desc = "Start Live Preview" })
