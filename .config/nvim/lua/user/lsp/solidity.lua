vim.lsp.config['solidity'] = {
	-- Command and arguments to start the server.
	cmd = { 'solidity-language-server', '--stdio', '--verbose' },

	-- Filetypes to automatically attach to.
	filetypes = { 'solidity' },

	root_markers = { '.git/', 'brownie-config.yaml' },

	settings = {
		solidity = {
		  -- Optional: Customize settings for solidity-ls
		  includePaths = { "./contracts" }, -- Paths for imports
		  remappings = { ["@chainlink/"] = "./build/contracts/dependencies/smartcontractkit/chainlink-evm@0.3.3/" }, -- Remappings for libraries
		  solcVersion = "0.8.20", -- Specify Solidity compiler version
		},
	  },
}
vim.lsp.enable('solidity')
