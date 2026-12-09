return {
  {
    "L3MON4D3/LuaSnip",

    build = "make install_jsregexp",
    dependencies = {
      "iurimateus/luasnip-latex-snippets.nvim",
      "saadparwaiz1/cmp_luasnip",
    },
    config = function()
      local ls = require("luasnip")

      ls.config.setup({ enable_autosnippets = true})

      require("luasnip-latex-snippets").setup({
        use_treesitter = false,
        allow_on_enter = true,
      })

      local function feed(k)
        vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes(k, true, false, true), "n", false)
      end

      vim.keymap.set({"i", "s"}, "<Tab>", function()
        if ls.expand_or_jumpable() then
          ls.expand_or_jump()
        else
          feed("<Tab>")
        end
      end, {silent = true})

      vim.keymap.set({"i", "s"}, "<S-Tab>", function()
        if ls.jumpable(-1) then
          ls.jump(-1)
        else
          feed("<S-Tab>")
        end
      end, {silent = true})
    end,
  }
}
