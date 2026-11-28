---@module "plugins.colorscheme"
--- Configuración del esquema de color principal (Bamboo) con soporte sólido oscuro
--- y opción preparada para transparencia/blur en Kitty.
return {
  {
    "ribru17/bamboo.nvim",
    lazy = false,
    priority = 1000, -- Cargar antes que los demás plugins para evitar parpadeos
    opts = {
      -- Estilo del tema: 'multiplex' (oscuro profundo con mayor contraste), 'vulgaris' (estándar), 'light'
      style = "multiplex",

      -- Fondo oscuro sólido activo por defecto.
      -- Para activar el blur/opacidad de Kitty, cambia `transparent = true` abajo
      -- y `lualine = { transparent = true }` (y opcionalmente `dim_inactive = false`).
      transparent = false,
      dim_inactive = true, -- Atenúa ligeramente las ventanas sin foco (desactivar si usas transparent = true)
      term_colors = true,
      ending_tildes = false,
      cmp_itemkind_reverse = false,

      -- Tipografía enriquecida para lectura rápida de código
      code_style = {
        comments = { italic = true },
        conditionals = { italic = true },
        keywords = { bold = true },
        functions = { bold = true },
        namespaces = { italic = true },
        parameters = { italic = true },
        strings = {},
        variables = {},
      },

      -- Barra de estado Lualine (cambia a `transparent = true` si activas el blur de Kitty)
      lualine = {
        transparent = false,
      },

      -- Diagnósticos LSP con subrayado ondulado (undercurl) y fondo sutil
      diagnostics = {
        darker = false,
        undercurl = true,
        background = true,
      },

      -- Cohesión visual para bordes redondeados, paneles flotantes y línea activa
      highlights = {
        NormalFloat = { fg = "$fg", bg = "$bg_d" },
        FloatBorder = { fg = "$green", bg = "$bg_d" },
        FloatTitle = { fg = "$yellow", bg = "$bg_d", fmt = "bold" },
        CursorLineNr = { fg = "$yellow", fmt = "bold" },
        WinSeparator = { fg = "$bg2" },
        WhichKeyBorder = { fg = "$green", bg = "$bg_d" },
        WhichKeyTitle = { fg = "$yellow", bg = "$bg_d", fmt = "bold" },
        SnacksPickerBorder = { fg = "$green", bg = "$bg_d" },
        SnacksPickerTitle = { fg = "$yellow", bg = "$bg_d", fmt = "bold" },
        SnacksNotifierBorderInfo = { fg = "$green", bg = "$bg_d" },
        SnacksNotifierBorderWarn = { fg = "$orange", bg = "$bg_d" },
        SnacksNotifierBorderError = { fg = "$red", bg = "$bg_d" },
        BlinkCmpMenu = { fg = "$fg", bg = "$bg_d" },
        BlinkCmpMenuBorder = { fg = "$green", bg = "$bg_d" },
        BlinkCmpDoc = { fg = "$fg", bg = "$bg_d" },
        BlinkCmpDocBorder = { fg = "$green", bg = "$bg_d" },
        BlinkCmpSignatureHelpBorder = { fg = "$green", bg = "$bg_d" },
      },
    },
    config = function(_, opts)
      require("bamboo").setup(opts)
      require("bamboo").load()
    end,
  },
}
