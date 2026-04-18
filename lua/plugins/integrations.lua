return {
  {
    "mistweaverco/kulala.nvim",
    ft = "http",
    config = function()
      require("kulala").setup({
        -- Open results in a horizontal split
        split_direction = "horizontal",
        -- Default view: "body", "headers", "headers_body"
        default_view = "body",
        -- Show response info
        show_url = true,
        show_http_info = true,
        show_headers = true,
        -- Format JSON responses with jq
        formatters = {
          json = { "jq", "." },
          html = { "tidy", "-i", "-q", "-" },
        },
        -- Environment file
        environment_scope = "b",
      })
    end,
    keys = {
      { "\\r", "<cmd>lua require('kulala').run()<cr>", desc = "Run HTTP Request" },
      { "\\p", "<cmd>lua require('kulala').jump_prev()<cr>", desc = "Previous Request" },
      { "\\n", "<cmd>lua require('kulala').jump_next()<cr>", desc = "Next Request" },
      { "\\c", "<cmd>lua require('kulala').copy()<cr>", desc = "Copy as cURL" },
    },
  },
}
