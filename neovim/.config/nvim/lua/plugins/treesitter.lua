-- nvim-treesitter's `main` branch is a full rewrite that needs Neovim 0.12+.
-- Older Neovim stays on the (archived) `master` branch and its old config API.
local use_main = vim.fn.has("nvim-0.12") == 1

local parsers = {
  -- languages (the verilog parser is called "systemverilog" on main, "verilog" on master)
  "lua", "c", "cpp", "python", "ruby", "rust", use_main and "systemverilog" or "verilog",
  "javascript", "typescript", "tsx", "html", "css", "latex", "bibtex",
  -- shell / nix
  "bash", "nix", "make", "cmake", "dockerfile",
  -- config / markup formats
  "json", "yaml", "toml", "ini", "xresources", "rasi",
  "markdown", "markdown_inline", "git_config", "gitcommit", "gitignore", "diff",
  -- neovim itself
  "vim", "vimdoc", "query", "regex",
}

local function config_main()
  local ts = require("nvim-treesitter")
  ts.setup()
  ts.install(parsers) -- no-op for parsers that are already installed

  vim.api.nvim_create_autocmd("FileType", {
    callback = function(args)
      local lang = vim.treesitter.language.get_lang(args.match)
      if not lang then return end
      local function start()
        if vim.api.nvim_buf_is_valid(args.buf) and pcall(vim.treesitter.start, args.buf, lang) then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end
      if pcall(vim.treesitter.language.add, lang) then
        start()
      elseif vim.tbl_contains(ts.get_available(), lang) then
        -- auto_install replacement: fetch the parser on demand, then start highlighting
        ts.install(lang):await(start)
      end
    end,
  })
end

local function config_master()
  require("nvim-treesitter.configs").setup({
    auto_install = true,
    ensure_installed = parsers,
    highlight = { enable = true },
    indent = { enable = true },
  })
end

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = use_main and "main" or "master",
    lazy = false,
    build = ":TSUpdate",
    config = use_main and config_main or config_master,
  },
}
