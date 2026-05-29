--
-- ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
-- ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
-- ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
-- ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
-- ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
-- ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝
--
-- File: plugins/comment.lua
-- Description: mini.comment config
return {{
    "nvim-mini/mini.comment",
    version = false,
    keys = {
        { "gcc", mode = { "n", "v" } },
        { "gc",  mode = { "n", "v" } },
        { "gbc", mode = { "n", "v" } },
        { "mO",  mode = { "n" } },
        { "mo",  mode = { "n" } },
        { "mA",  mode = { "n" } },
    },
    opts = {
        mappings = {
            comment = "gc",
            comment_line = "gcc",
            textobject = "gc",
        },
    },
    config = function(_, opts)
        local comment = require("mini.comment")
        comment.setup(opts)

        -- Block comment toggle (like Comment.nvim's gbc)
        vim.keymap.set({ "n", "v" }, "gbc", function()
            vim.api.nvim_feedkeys("Vgc", "n", false)
        end, { desc = "Comment toggle block" })

        -- Comment above
        vim.keymap.set("n", "mO", function()
            vim.api.nvim_feedkeys("m`O<Esc>gcc", "n", false)
        end, { desc = "Comment above" })

        -- Comment below
        vim.keymap.set("n", "mo", function()
            vim.api.nvim_feedkeys("m`o<Esc>gcc", "n", false)
        end, { desc = "Comment below" })

        -- Comment at end of line
        vim.keymap.set("n", "mA", function()
            vim.api.nvim_feedkeys("m`A <Esc>gcc$", "n", false)
        end, { desc = "Comment at end of line" })
    end,
}}
