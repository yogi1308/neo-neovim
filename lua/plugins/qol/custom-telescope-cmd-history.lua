local history = {} -- { {cmd=, output=} }, newest first. output == nil means "not captured yet"

local pickers = require("telescope.pickers")
local finders = require("telescope.finders")
local conf = require("telescope.config").values
local previewers = require("telescope.previewers")
local actions = require("telescope.actions")
local action_state = require("telescope.actions.state")

local function lines(s)
    return vim.split(s or "", "\n", { plain = true })
end

-- Strip leading/trailing newlines that redir / nvim_exec2 add.
local function clean(s)
    return ((s or ""):gsub("^%s*\n", ""):gsub("%s+$", ""))
end

local function record(cmd, output)
    history = vim.tbl_filter(function(h) return h.cmd ~= cmd end, history)
    table.insert(history, 1, { cmd = cmd, output = clean(output) })
end

-- Capture every typed ":" command: redir starts before it runs, ends right after.
vim.api.nvim_create_autocmd("CmdlineLeave", {
    pattern = ":",
    callback = function()
        if vim.v.event.abort then return end
        local cmd = vim.fn.getcmdline()
        if cmd == "" or cmd:match("^%s*redir") then return end
        vim.g.__cmd_out = ""
        if not pcall(function() vim.cmd("redir => g:__cmd_out") end) then return end
        vim.schedule(function()
            pcall(function() vim.cmd("redir END") end)
            record(cmd, vim.g.__cmd_out)
        end)
    end,
})

local function chronological_sorter()
    local sorter = conf.generic_sorter({})
    local score = sorter.scoring_function
    -- Fuzzy score only decides match / no match; order stays chronological.
    sorter.scoring_function = function(self, prompt, line, entry)
        if prompt == "" then return entry.idx end
        local s = score(self, prompt, line, entry)
        return s < 0 and s or entry.idx
    end
    return sorter
end

local function command_picker()
    -- Append older native history (newest first) after captured entries.
    local seen = {}
    for _, item in ipairs(history) do seen[item.cmd] = true end
    for i = vim.fn.histnr(":"), 1, -1 do
        local cmd = vim.fn.histget(":", i)
        if cmd ~= "" and not seen[cmd] then
            seen[cmd] = true
            table.insert(history, { cmd = cmd })
        end
    end

    local function selected(prompt_bufnr, fn)
        return function()
            local entry = action_state.get_selected_entry()
            if not entry then return end
            actions.close(prompt_bufnr)
            fn(entry.value)
        end
    end

    local idx = 0
    pickers.new({
        sorting_strategy = "descending", -- newest sits at the bottom, next to the prompt
        layout_strategy = "horizontal",
        layout_config = {
            prompt_position = "bottom",
            horizontal = { preview_width = 0.65, width = 0.9, height = 0.8 },
        },
    }, {
        prompt_title = "Command History",
        finder = finders.new_table({
            results = history,
            entry_maker = function(item)
                idx = idx + 1
                return { value = item, display = item.cmd, ordinal = item.cmd, idx = idx }
            end,
        }),
        sorter = chronological_sorter(),
        previewer = previewers.new_buffer_previewer({
            title = "Command Output",
            define_preview = function(self, entry)
                local out = entry.value.output
                if out == nil then
                    out = "Output not captured yet. Press <CR> to re-run and capture."
                elseif out == "" then
                    out = "(no output)"
                end
                vim.api.nvim_buf_set_lines(self.state.bufnr, 0, -1, false, lines(out))
            end,
        }),
        attach_mappings = function(bufnr, map)
            -- Re-run after the picker closes, capture output (including errors), move to top.
            actions.select_default:replace(selected(bufnr, function(item)
                vim.schedule(function()
                    local ok, res = pcall(vim.api.nvim_exec2, item.cmd, { output = true })
                    local out = clean(ok and res.output or tostring(res))
                    if out ~= "" then
                        vim.notify(out, ok and vim.log.levels.INFO or vim.log.levels.ERROR, {
                            title = ":" .. item.cmd,
                        })
                    end
                    record(item.cmd, out)
                end)
            end))

            -- Output in a scratch buffer.
            map("n", "o", selected(bufnr, function(item)
                vim.cmd("enew")
                local buf = vim.api.nvim_get_current_buf()
                vim.bo[buf].buftype = "nofile"
                vim.bo[buf].bufhidden = "wipe"
                vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines(item.output))
                vim.bo[buf].modifiable = false
            end))

            -- Yank output to default register and system clipboard.
            map("n", "y", selected(bufnr, function(item)
                vim.fn.setreg('"', item.output or "")
                vim.fn.setreg("+", item.output or "")
            end))

            -- Insert mode <Esc> keeps Telescope's default (go to normal mode);
            -- normal mode <Esc> closes the picker.
            map("n", "<Esc>", actions.close)
            return true
        end,
    }):find()
end

return {
    "nvim-telescope/telescope.nvim",
    keys = {
        { "<leader>fc", command_picker, desc = "Command history and output" },
    },
}
