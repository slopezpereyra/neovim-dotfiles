-- lua/clangformat.lua

-- Referencia oficial: :help LspAttach
-- Creamos un autocomando que se dispara cada vez que un LSP se conecta a un buffer.
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspConfig_Clangd", { clear = true }),
    callback = function(ev)
        -- Obtenemos el cliente que se acaba de conectar
        local client = vim.lsp.get_client_by_id(ev.data.client_id)

        -- Verificamos si el servidor es específicamente "clangd"
        -- Si quieres que este keymap sirva para TODOS los lenguajes, borra este "if"
        if client.name == "clangd" then
            -- Creamos el keymap <leader>f solo en este buffer
            -- Referencia: :help vim.lsp.buf.format
            vim.keymap.set('n', '<leader>f', function()
                vim.lsp.buf.format({ async = true })
                print("Formatted with LSP (clangd).")
            end, { buffer = ev.buf, desc = "Format file (clangd)" })
        end
    end,
})
