-- ============================================================================
-- Options (Opciones Generales y Estéticas de Neovim)
-- ============================================================================
-- Este archivo se carga automáticamente ANTES del inicio de lazy.nvim.
-- Opciones predeterminadas de LazyVim:
-- https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

-- Ecosistema Python (leído por lazyvim.plugins.extras.lang.python)
vim.g.lazyvim_python_lsp = "basedpyright"
vim.g.lazyvim_python_ruff = "ruff"

-- Ecosistema Rust (leído por lazyvim.plugins.extras.lang.rust)
vim.g.lazyvim_rust_diagnostics = "rust-analyzer"

-- ============================================================================
-- Ajustes Visuales y de Experiencia de Edición
-- ============================================================================
local opt = vim.opt

opt.relativenumber = true -- Números de línea relativos
opt.cursorline = true -- Resaltar la línea actual del cursor
opt.wrap = false -- Evitar salto de línea automático en código
opt.scrolloff = 8 -- Margen vertical al desplazar el cursor
opt.sidescrolloff = 8 -- Margen horizontal al desplazar el cursor
opt.splitkeep = "screen" -- Mantener el texto estable al abrir/cerrar splits
opt.termguicolors = true -- Colores de 24 bits

-- Opacidad de menús y ventanas flotantes:
-- 0 mantiene el fondo oscuro sólido nítido; si activas el blur de Kitty, puedes probar 10.
opt.pumblend = 0
opt.winblend = 0

-- Caracteres limpios para bordes de splits, pliegues (folds), diffs y fin de archivo
opt.fillchars = {
  foldopen = "",
  foldclose = "",
  fold = " ",
  foldsep = " ",
  diff = "╱",
  eob = " ",
  vert = "▕",
  horiz = "━",
}

-- Bordes redondeados globales para ventanas flotantes de diagnósticos LSP (<leader>cd)
vim.diagnostic.config({
  float = {
    border = "rounded",
    source = "if_many",
  },
})
