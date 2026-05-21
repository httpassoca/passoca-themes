return {
    {
        "bjarneo/aether.nvim",
        name = "aether",
        priority = 1000,
        opts = {
            disable_italics = false,
            colors = {
                -- Monotone shades (base00-base07)
                base00 = "#000000", -- Default background
                base01 = "#2b0609", -- Lighter background (status bars)
                base02 = "#000000", -- Selection background
                base03 = "#2b0609", -- Comments, invisibles
                base04 = "#fff8fa", -- Dark foreground
                base05 = "#ffffff", -- Default foreground
                base06 = "#ffffff", -- Light foreground
                base07 = "#fff8fa", -- Light background

                -- Accent colors (base08-base0F)
                base08 = "#ff0f1f", -- Variables, errors, red
                base09 = "#ff878e", -- Integers, constants, orange
                base0A = "#ff3646", -- Classes, types, yellow
                base0B = "#ff4b4b", -- Strings, green
                base0C = "#ffa9c8", -- Support, regex, cyan
                base0D = "#f11414", -- Functions, keywords, blue
                base0E = "#ff6969", -- Keywords, storage, magenta
                base0F = "#ffaeb4", -- Deprecated, brown/yellow
            },
        },
        config = function(_, opts)
            require("aether").setup(opts)
            vim.cmd.colorscheme("aether")

            -- Enable hot reload
            require("aether.hotreload").setup()
        end,
    },
    {
        "LazyVim/LazyVim",
        opts = {
            colorscheme = "aether",
        },
    },
}
