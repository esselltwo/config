vim.lsp.config["tinymist"] = {

    cmd = { "tinymist" },

    filetypes = { "typst" },

    settings = {
        formatterMode = "typstyle",
        formatterProseWrap = true, -- wrap lines in content mode
        formatterPrintWidth = 80,  -- limit line length to 80 if possible
        formatterIndentSize = 2,   -- indentation width
    }

}

vim.lsp.enable("tinymist")

vim.lsp.config.badness = {
  cmd = { "badness", "lsp" },
  filetypes = { "tex", "latex", "plaintex", "bib" },
  root_markers = { "badness.toml", ".git" },
}
vim.lsp.enable("badness")

vim.keymap.set("n", "<leader>f", function()
    vim.lsp.buf.format({async = false, timeout_ms = 10000})
end)
