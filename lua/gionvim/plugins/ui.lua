return {
    -- Experimental beautification
    {
        "folke/noice.nvim",
        event = "VeryLazy",
        opts = {
            lsp = {
                override = {
                    ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
                    ["vim.lsp.util.stylize_markdown"] = true,
                },
            },
            presets = {
                bottom_search = true,
                command_palette = true,
                long_message_to_split = true,
                inc_rename = true,
                lsp_doc_border = true,
            },
            routes = {
                filter = {
                    event = "msg_show",
                    any = {
                        { find = "%d+L, %d+B" },
                        { find = "; after #%d+" },
                        { find = "; before #%d+" },
                    },
                },
                view = "mini",
            },
        },
        keys = {
            {
                "<S-Enter>",
                function()
                    require("noice").redirect(vim.fn.getcmdline())
                end,
                mode = "c",
                desc = "Redirect Cmdline",
            },
            {
                "<leader>ul",
                function()
                    require("noice").cmd("last")
                end,
                desc = "Noice Last Message",
            },
            {
                "<leader>uh",
                function()
                    require("noice").cmd("history")
                end,
                desc = "Noice History",
            },
            {
                "<leader>ua",
                function()
                    require("noice").cmd("all")
                end,
                desc = "Noice All",
            },
            {
                "<leader>ud",
                function()
                    require("noice").cmd("dismiss")
                end,
                desc = "Dismiss All",
            },
            {
                "<leader>up",
                function()
                    require("noice").cmd("pick")
                end,
                desc = "Noice Snacks",
            },
            {
                "<c-f>",
                function()
                    if not require("noice.lsp").scroll(4) then
                        return "<c-f>"
                    end
                end,
                silent = true,
                expr = true,
                desc = "Scroll Forward",
                mode = { "i", "n", "s" },
            },
            {
                "<c-b>",
                function()
                    if not require("noice.lsp").scroll(-4) then
                        return "<c-b>"
                    end
                end,
                silent = true,
                expr = true,
                desc = "Scroll Backward",
                mode = { "i", "n", "s" },
            },
        },
        config = function(_, opts)
            if vim.o.filetype == "lazy" then
                vim.cmd([[messages clear]])
            end
            require("noice").setup(opts)
        end,
    },
    -- Scroll bar
    {
        "petertriho/nvim-scrollbar",
        event = "LazyFile",
        config = function()
            require("scrollbar").setup({
                exclude = {
                    buftypes = { "terminal", "nofile", "prompt", "popup", "qf" },
                    filetypes = {
                        "lazy",
                        "mason",
                        "snacks_dashboard",
                    },
                },
                providers = {
                    gitsigns = true,
                },
            })
        end,
    },
    {
        "snacks.nvim",
        opts = {
            indent = { enabled = true },
            input = { enabled = true },
            notifier = { enabled = true },
            scope = { enabled = true },
            scroll = { enabled = true },
            statuscolumn = { enabled = false },
            toggle = { map = GionVim.safe_keymap_set },
            words = { enabled = true },
        },
        keys = {
            {
                "<leader>uH",
                function()
                    if Snacks.config.picker and Snacks.config.picker.enabled then
                        Snacks.picker.notifications()
                    else
                        Snacks.notifier.show_history()
                    end
                end,
                desc = "Notifications History",
            },
            {
                "<leader>uf",
                function()
                    Snacks.notifier.hide()
                end,
                desc = "Dismiss All Notifications",
            },
        },
    },

    {
        "snacks.nvim",
        opts = {
            dashboard = {
                preset = {
                    pick = function(cmd, opts)
                        return GionVim.pick(cmd, opts)()
                    end,
                    -- https://patorjk.com/software/taag/#p=display&f=ANSI%20Shadow&t=gionvim
                    header = [[
   ██████╗    ██╗    ██████╗    ███╗   ██╗   ██╗   ██╗  ██╗  ███╗   ███╗
  ██╔════╝    ██║   ██╔═══██╗   ████╗  ██║   ██║   ██║  ██║  ████╗ ████║
  ██║  ███╗   ██║   ██║   ██║   ██╔██╗ ██║   ██║   ██║  ██║  ██╔████╔██║
  ██║   ██║   ██║   ██║   ██║   ██║╚██╗██║   ╚██╗ ██╔╝  ██║  ██║╚██╔╝██║
  ╚██████╔╝   ██║   ╚██████╔╝   ██║ ╚████║    ╚████╔╝   ██║  ██║ ╚═╝ ██║
   ╚═════╝    ╚═╝    ╚═════╝    ╚═╝  ╚═══╝     ╚═══╝    ╚═╝  ╚═╝     ╚═╝
                    ]],
                    keys = {
                        {
                            icon = " ",
                            key = "f",
                            desc = "Find File",
                            action = ":lua Snacks.dashboard.pick('files')",
                        },
                        { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
                        {
                            icon = " ",
                            key = "g",
                            desc = "Find Text",
                            action = ":lua Snacks.dashboard.pick('live_grep')",
                        },
                        {
                            icon = " ",
                            key = "r",
                            desc = "Recent Files",
                            action = ":lua Snacks.dashboard.pick('oldfiles')",
                        },
                        {
                            icon = " ",
                            key = "c",
                            desc = "Config",
                            action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
                        },
                        { icon = " ", key = "s", desc = "Restore Session", section = "session" },
                        { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
                        { icon = " ", key = "q", desc = "Quit", action = ":qa" },
                    },
                },
            },
        },
    },
}
