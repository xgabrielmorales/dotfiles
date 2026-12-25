return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "hrsh7th/nvim-cmp",
    "hrsh7th/cmp-nvim-lsp",
  },
  config = function()
    local function on_attach(client, bufnr)
      if client.name == "ruff" or client.name == "nixd" then
        client.server_capabilities.hoverProvider = false
      end

      if client.name == "ts_ls" then
        client.server_capabilities.documentFormattingProvider = false
      end

      if client.root_dir and client.name ~= "null-ls" then
        vim.api.nvim_buf_call(bufnr, function()
          vim.cmd.bcd(client.root_dir)
        end)
      end

      -- Local Keybindings
      local map = vim.keymap.set
      local bufopts = { noremap = true, silent = true, buffer = bufnr }

      -- Buffer
      map("n", "<M-.>", vim.lsp.buf.definition, bufopts)
      map("n", "<M-,>", function()
        vim.lsp.buf.references({ includeDeclaration = false })
      end, bufopts)
      map("n", "<leader>ca", vim.lsp.buf.code_action, bufopts)
      map("n", "<leader>gr", vim.lsp.buf.rename, bufopts)
      map("n", "K", function()
        vim.lsp.buf.hover({ border = "single" })
      end, bufopts)
      map("n", "<leader>cf", function()
        vim.lsp.buf.format({ async = true, timeout_ms = 3000 })
      end, bufopts)

      -- Diagnostic
      -- stylua: ignore start
      map("n", "<leader>dn", function() vim.diagnostic.jump({ count = 1 }) end)
      map("n", "<leader>dp", function() vim.diagnostic.jump({ count = -1 }) end)
      map("n", "<leader>df", vim.diagnostic.open_float)
      -- stylua: ignore end
    end

    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("lsp_attach", {}),
      callback = function(args)
        on_attach(assert(vim.lsp.get_client_by_id(args.data.client_id)), args.buf)
      end,
    })

    vim.lsp.config("*", { capabilities = require("cmp_nvim_lsp").default_capabilities() })

    vim.diagnostic.config({
      float = { border = "single" },
      severity_sort = false,
      signs = true,
      underline = true,
      update_in_insert = false,
      virtual_text = false,
    })

    -- LSP Servers Configuration
    local servers = {
      "bashls",
      "docker_language_server",
      "eslint",
      "ruff",
      "rumdl",
      "rust_analyzer",
      "terraformls",
      "tombi",
      "ts_ls",
      "yamlls",
      "zuban",
    }

    -- https://github.com/LuaLS/lua-language-server
    vim.lsp.config["lua_ls"] = {
      settings = {
        Lua = {
          telemetry = { enable = false },
          diagnostics = {
            globals = { "vim", "require" },
          },
          workspace = {
            library = {
              [vim.fn.expand("$VIMRUNTIME/lua")] = true,
              [vim.fn.expand("$VIMRUNTIME/lua/vim/lsp")] = true,
            },
          },
        },
      },
    }

    -- JsonLS
    vim.lsp.config["jsonls"] = {
      init_options = {
        provideFormatter = false,
      },
    }

    -- Nix
    vim.lsp.config["nil_ls"] = {
      settings = {
        ["nil"] = {
          formatting = {
            command = { "nixfmt" },
          },
        },
      },
    }

    -- nixd: completion for NixOS / home-manager options (hostname == flake host)
    local flake = vim.fn.expand("~/dotfiles/.config/nixos")
    local host = vim.fn.hostname()
    vim.lsp.config["nixd"] = {
      settings = {
        nixd = {
          formatting = { command = { "nixfmt" } },
          options = {
            nixos = {
              expr = string.format('(builtins.getFlake "%s").nixosConfigurations.%s.options', flake, host),
            },
            ["home-manager"] = {
              expr = string.format(
                '(builtins.getFlake "%s").nixosConfigurations.%s.options.home-manager.users.type.getSubOptions []',
                flake,
                host
              ),
            },
          },
        },
      },
    }

    -- Enable all configured LSP servers
    local all_servers = vim.list_extend(servers, { "lua_ls", "jsonls", "nil_ls", "nixd" })
    vim.lsp.enable(all_servers)
  end,
}
