local function can_build_parsers()
  return vim.fn.executable("tree-sitter") == 1 and vim.fn.executable("cc") == 1
end

return {
  "nvim-treesitter/nvim-treesitter",
  build = function()
    if can_build_parsers() then
      LazyVim.treesitter.build(function()
        require("nvim-treesitter").update(nil, { summary = true })
      end)
    end
  end,
  opts = function(_, opts)
    -- Use built-in syntax highlighting on servers without parser build tools.
    if not can_build_parsers() then
      opts.ensure_installed = {}
    else
      opts.ensure_installed = {
        "bash",
        "diff",
        "git_config",
        "gitcommit",
        "gitignore",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "query",
        "tmux",
        "toml",
        "vim",
        "vimdoc",
        "yaml",
      }
    end
  end,
}
