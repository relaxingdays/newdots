{ pkgs, ... }:
{
  programs.nixvim = {

    plugins.luasnip.enable = true;

    plugins.cmp = {
      enable = true;
      autoEnableSources = true;

      settings = {
        snippet.expand.__raw =
          "function(args) require('luasnip').lsp_expand(args.body) end";

        sources = [
          { name = "nvim_lsp"; }
          { name = "luasnip"; }
          { name = "buffer"; }
          { name = "path"; }
        ];

        mapping = {
          "<C-space>" = { __raw = "cmp.mapping.complete()"; };
          "<C-e>"     = { __raw = "cmp.mapping.abort()"; };

          "<Tab>" = {
            __raw = ''
              cmp.mapping(function(fallback)
                if cmp.visible() then
                  cmp.confirm({ select = true })
                elseif require('luasnip').locally_jumpable(1) then
                  require('luasnip').jump(1)
                else
                  fallback()
                end
              end, { "i", "s" })
            '';
          };

          "<S-Tab>" = {
            __raw = ''
              cmp.mapping(function(fallback)
                if require('luasnip').locally_jumpable(-1) then
                  require('luasnip').jump(-1)
                else
                  fallback()
                end
              end, { "i", "s" })
            '';
          };

          "<Up>" = {
            __raw = ''
              cmp.mapping(function(fallback)
                if cmp.visible() then cmp.select_prev_item() else fallback() end
              end, { "i", "s" })
            '';
          };
          "<Down>" = {
            __raw = ''
              cmp.mapping(function(fallback)
                if cmp.visible() then cmp.select_next_item() else fallback() end
              end, { "i", "s" })
            '';
          };

          "<C-p>" = { __raw = "cmp.mapping.select_prev_item()"; };
          "<C-n>" = { __raw = "cmp.mapping.select_next_item()"; };
          "<C-b>" = { __raw = "cmp.mapping.scroll_docs(-4)"; };
          "<C-f>" = { __raw = "cmp.mapping.scroll_docs(4)"; };
        };
      };
    };
  };
}

