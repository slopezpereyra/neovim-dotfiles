function toggle_font()
    local config_file = vim.fn.expand('~/.config/alacritty/alacritty.toml')
    local current_font = vim.fn.system('grep -E "family *= *" ' .. config_file)

    if current_font:match("Iosevka Nerd Font") then
        -- Change to Departure Mono Nerd Font
        vim.fn.system('sed -i "s/Iosevka Nerd Font/Departure Mono Nerd Font/g" ' .. config_file)
    else
        -- Change to Iosevka Nerd Font
        vim.fn.system('sed -i "s/Departure Mono Nerd Font/Iosevka Nerd Font/g" ' .. config_file)
    end

--    -- Reload Alacritty to apply the changes
--    vim.fn.system('pkill -SIGUSR1 alacritty')
end



-- Map a key to toggle the font, e.g., <Leader>f
vim.api.nvim_set_keymap('n', '<Leader>m', ':lua toggle_font()<CR>', { noremap = true, silent = true })
