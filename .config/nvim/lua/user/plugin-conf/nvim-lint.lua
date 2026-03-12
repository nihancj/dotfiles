local lint = require("lint")

vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
  callback = function()
	lint.try_lint()
  end,
})

lint.linters_by_ft = {
  solidity = { "solhint" },
}
