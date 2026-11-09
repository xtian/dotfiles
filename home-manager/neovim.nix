{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    vimdiffAlias = true;
    withPython3 = false;
    withRuby = false;

    plugins = with pkgs.vimPlugins; [
      gruvbox-nvim
      vim-airline
      vim-airline-themes
    ];

    initLua = ''
      vim.opt.shortmess:append("I")

      vim.cmd("colorscheme gruvbox")

      vim.opt.laststatus = 2

      local function airline_theme()
        return "base16_gruvbox_" .. vim.o.background .. "_medium"
      end

      vim.g.airline_theme = airline_theme()

      vim.api.nvim_create_autocmd("OptionSet", {
        pattern = "background",
        callback = function()
          if vim.fn.exists(":AirlineTheme") == 2 then
            vim.cmd("AirlineTheme " .. airline_theme())
          end
        end,
      })

      vim.g.airline_left_sep = ""
      vim.g.airline_right_sep = ""

      vim.g["airline#extensions#tabline#left_sep"] = ""
      vim.g["airline#extensions#tabline#left_alt_sep"] = ""

      vim.g["airline#extensions#tabline#enabled"] = 1

      vim.keymap.set('i', '<C-c>', '<Esc>', { noremap = true })
    '';
  };
}
