return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  branch = "main",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").setup({
      install_dir = vim.fn.stdpath("data") .. "/site",
    })
    require("nvim-treesitter").install({
      "python",
      "bash",
      "dockerfile",
      "git_config",
      "gitcommit",
      "gitignore",
      "javascript",
      "json",
      "lua",
      "nix",
      "rust",
      "terraform",
      "toml",
      "tsx",
      "typescript",
      "yaml",
      "zsh",
    })

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        if pcall(vim.treesitter.start, args.buf) then
          vim.wo[0][0].foldmethod = "expr"
        end
      end,
    })
  end,
}
