local keymap = vim.keymap

keymap.set({"i","n"}, "<C-s>", "<ESC>:w<CR>")
keymap.set("n", "<Tab>", "<Cmd>BufferLineCycleNext<CR>", { desc = "Next buffer" })
keymap.set("n", "<S-Tab>", "<Cmd>BufferLineCyclePrev<CR>", { desc = "Previous buffer" })
keymap.set({"n", "x"}, "<Down>", "gj", {})
keymap.set({"n", "x"}, "<Up>", "gk", {})
keymap.set("i", "<Down>", "<C-o>gj", {})
keymap.set("i", "<Up>", "<C-o>gk", {})

keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })
