--
-- Roslyn
--
-- https://github.com/dotnet/vscode-csharp/blob/main/test/unitTests/configurationMiddleware.test.ts
-- https://github.com/dotnet/vscode-csharp/blob/main/test/lsptoolshost/unitTests/configurationMiddleware.test.ts
--
---@type vim.lsp.Config
return {
	get_language_id = function(_, filetype)
		local bufnr = _
		local bufname = vim.api.nvim_buf_get_name(bufnr)

		if filetype == "cs" or bufname:match("%.cs$") then
			return "csharp"
		end

		if filetype == "razor" or filetype == "cshtml" or bufname:match("%.cshtml$") or bufname:match("%.razor$") then
			return "razor"
		end

		if filetype == "html" and bufname:match("__virtual%.html$") then
			return "html"
		end

		return filetype ~= "" and filetype or "csharp"
	end,
	filetypes = { "cs", "razor", "cshtml" },
	settings = {
		["csharp|background_analysis"] = {
			dotnet_analyzer_diagnostics_scope = "fullSolution",
			dotnet_compiler_diagnostics_scope = "openFiles",
		},
		["csharp|inlay_hints"] = {
			csharp_enable_inlay_hints_for_implicit_object_creation = true,
			csharp_enable_inlay_hints_for_implicit_variable_types = true,
			csharp_enable_inlay_hints_for_lambda_parameter_types = true,
			csharp_enable_inlay_hints_for_types = true,
			dotnet_enable_inlay_hints_for_indexer_parameters = true,
			dotnet_enable_inlay_hints_for_literal_parameters = true,
			dotnet_enable_inlay_hints_for_object_creation_parameters = true,
			dotnet_enable_inlay_hints_for_other_parameters = true,
			dotnet_enable_inlay_hints_for_parameters = true,
			dotnet_suppress_inlay_hints_for_parameters_that_differ_only_by_suffix = true,
			dotnet_suppress_inlay_hints_for_parameters_that_match_argument_name = true,
			dotnet_suppress_inlay_hints_for_parameters_that_match_method_intent = true,
		},
		["csharp|symbol_search"] = {
			dotnet_search_reference_assemblies = true,
		},
		["csharp|completion"] = {
			dotnet_show_name_completion_suggestions = true,
			dotnet_show_completion_items_from_unimported_namespaces = true,
			dotnet_provide_regex_completions = true,
		},
		["csharp|code_lens"] = {
			dotnet_enable_references_code_lens = true,
		},
		["csharp|formatting"] = {
			dotnet_organize_imports_on_format = true,
		},
	},
}

