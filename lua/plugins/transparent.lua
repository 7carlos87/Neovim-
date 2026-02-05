return {
  "xiyaowong/nvim-transparent",
  config = function()
    require("transparent").setup({
      extra_groups = { "NvimTreeNormal" }, -- Añade grupos de otros plugins si es necesario
    })
  end
}
