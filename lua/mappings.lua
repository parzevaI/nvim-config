require "nvchad.mappings"

local map = vim.keymap.set

-- Goodmorning, how are you doing today?
print('hello, how are you doing today?')

-- FUNCTIONS
local function move_or_create_win(key)
  local fn = vim.fn
  local curr_win = fn.winnr()
  vim.cmd("wincmd " .. key)        --> attempt to move

  if (curr_win == fn.winnr()) then --> didn't move, so create a split
    if key == "h" or key == "l" then
      vim.cmd("wincmd v")
    else
      vim.cmd("wincmd s")
    end

    vim.cmd("wincmd " .. key)
  end
end

local bar_run = require("configs.bar_run")

-- add yours here
-- NAVIGATION
map({"n", "v"}, "H", "b", { desc = "move left more" })
-- map({"n", "v"}, "<s-left>", "b", { desc = "move left more" })

map({"n", "v"}, "L", "w", { desc = "move right more" })
-- map({"n", "v"}, "<s-right>", "w", { desc = "move right more" })

-- map({"n", "v"}, "J", "3j", { desc = "move down more" })
-- map({"n", "v"}, "K", "3k", { desc = "move up more" })
map({"n", "v"}, "J", "}", { desc = "move down more" })
map({"n", "v"}, "K", "{", { desc = "move up more" })


map({ "n", "v" }, "s", "/", { desc = "flash search" })
map({"n", "v"}, "n", "nzz", { desc = "next result" })


map({"n", "v"}, "j", "gj", { desc = "move down" })
map({"n", "v"}, "k", "gk", { desc = "move up" })

map({"n", "v"}, "*", "*N", { desc = "highlight instances of word under cursor" })




-- Actions
map("n", "w", ":w<CR>", { desc = "quick save" })
map("n", "<leader>q", ":q<CR>", { desc = "quick quit" })
map("n", "<leader>a", ":qa<CR>", { desc = "quick quit" })

map("n", "U", "<C-r>", { desc = "redo" })

map("n", "gp", "'[V']", { desc = "select last change/paste" })

map("n", "E", "<cmd>TSJToggle<CR>", { desc = "Toggle block collapse" })

map("n", "<C-a>", "ggVG", { desc = "Select all" })

map("n", "g.", ":!open .", { desc = "Open current directory in finder" })

--has problems with pasting in text from system clipboard
-- map("v", "p", "c<C-r>*<esc>", { desc = "paste in visual mode" }) -- keeps the yank register the same



-- Picker
map("n", "<leader>fa", function()
  require("snacks").picker.smart()
end, {desc = "Smart Find Files"} )

map("n", "<leader>fb,", function()
  require("snacks").picker.buffers()
end, {desc = "Buffers"} )

map("n", "<leader>fw", function()
  require("snacks").picker.grep()
end, {desc = "Grep"} )

map("n", "<leader>f;", function()
  require("snacks").picker.command_history()
end, {desc = "Command History"} )

map("n", "<leader>fn", function()
  require("snacks").picker.notifications()
end, {desc = "Notification History"} )

map("n", "e", function()
  require("snacks").explorer()
end, {desc = "File Explorer"} )


-- Splits
map("n", "<C-h>", function()
  move_or_create_win("h")
end, { desc = "move or create left split" })

map("n", "<C-j>", function()
  move_or_create_win("j")
end, { desc = "move or create left split" })

map("n", "<C-k>", function()
  move_or_create_win("k")
end, { desc = "move or create left split" })

map("n", "<C-l>", function()
  move_or_create_win("l")
end, { desc = "move or create left split" })


-- Comment
map("n", "/", function()
  require("Comment.api").toggle.linewise.current()
end, { desc = "Comment Toggle" })

map("v", "/",
  "<ESC><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>",
  { desc = "Comment Toggle" }
)



-- Terminal
map("n", "\\", function()
  require("nvchad.term").toggle { pos = "float", id = "floatTerm" }
end, { desc = "open floating term" })

map("t", "\\", function()
  local win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_close(win, true)
end, { desc = "close term in terminal mode" })


map("n", "<Bar>", function()
  bar_run:runfile(vim.fn.getreg('%'))
end, { desc = "bar run from file" })

map("t", "<Bar>", function()
  bar_run:runfile(vim.fn.getreg('#'))
end, { desc = "bar run from terminal" })


-- Luasnip
map({"i","s"}, "<c-l>", function()
  require("luasnip").jump(1)
end, {
    silent = true,
    desc = "forward one selection",
  })

map({"i","s"}, "<c-h>", function()
  require("luasnip").jump(-1)
end, {
    silent = true,
    desc = "back one selection",
  })


-- Was Here Before
map({"n","v"}, ";", ":", { desc = "CMD enter command mode" })
map({"i","c"}, "jk", "<ESC>")
map("i", "jj", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
