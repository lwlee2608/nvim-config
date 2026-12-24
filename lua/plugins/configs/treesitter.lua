require("nvim-treesitter").install {
  "bash",
  "c",
  "cpp",
  "go",
  "json",
  "lua",
  "markdown",
  "markdown_inline",
  "python",
  "rust",
  "vim",
  "vimdoc",
  "yaml",
}

vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    if pcall(vim.treesitter.start, args.buf) then
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
  end,
})
