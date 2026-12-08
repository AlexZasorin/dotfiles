return {
  '3rd/image.nvim',
  build = false, -- magick_cli needs no luarocks build
  opts = {
    -- Zellij draws sixel images but drops kitty graphics codes
    backend = vim.env.ZELLIJ and 'sixel' or 'kitty',
    processor = 'magick_cli',
    integrations = {
      markdown = {
        only_render_image_at_cursor = true,
        only_render_image_at_cursor_mode = 'popup',
      },
    },
  },
}
