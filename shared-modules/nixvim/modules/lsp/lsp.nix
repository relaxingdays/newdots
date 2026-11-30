{ ... }:
{
	programs.nixvim.lsp = {
		servers = {
      nil_ls.enable = true;
      ts_ls.enable = true;
      rust_analyzer.enable = true;
      sqlls.enable = true;
      html.enable = true;
      pylsp.enable = true;
      tailwindcss.enable = true;
      oxlint.enable = true;
      sourcekit.enable = true;
		};
	};

}
