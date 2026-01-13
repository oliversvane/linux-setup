-- Function to run ruff and open files with errors
function OpenRuffErrorFiles()
  vim.fn.jobstart(
    { "ruff", "check", "--output-format=json", "." },
    {
      stdout_buffered = true,
      on_stdout = function(_, data)
        if not data or #data == 0 then return end
        
        local full_output = table.concat(data)
        local files = {}
        
        local ok, diagnostics = pcall(vim.json.decode, full_output)
        
        if ok and type(diagnostics) == "table" then
          for _, diag in ipairs(diagnostics) do
            files[diag.filename] = true
          end
        end
        
        for file, _ in pairs(files) do
          vim.cmd("edit " .. vim.fn.fnameescape(file))
          -- <--- NEW: Set a buffer-local variable on the newly opened buffer
          vim.api.nvim_buf_set_var(0, "ruff_error_file_open", true)
        end
      end,
    }
  )
end
-- Autoclose file if no ruff errors on save
vim.api.nvim_create_autocmd("BufWritePost", {
  pattern = "*.py", 
  callback = function()
    local should_auto_close = vim.b.ruff_error_file_open

    if not should_auto_close then
      return -- Exit if the buffer was not opened by our function
    end
    
    -- Rest of your logic remains the same (using table.concat, etc.)
    local file = vim.fn.expand("%:p")
    vim.fn.jobstart(
      { "ruff", "check", "--output-format=json", file },
      {
        stdout_buffered = true,
        on_stdout = function(_, data)
          local has_errors = false
          
          if data and #data > 0 then
            local full_output = table.concat(data)
            local ok, diagnostics = pcall(vim.json.decode, full_output)
            
            if ok and type(diagnostics) == "table" and #diagnostics > 0 then
              has_errors = true
            end
          end

          if not has_errors then
            vim.schedule(function()
              -- When closing, it's still best to delete the var with the API
              -- because setting vim.b.var = nil doesn't always guarantee deletion.
              vim.api.nvim_buf_del_var(0, "ruff_error_file_open") 
              pcall(vim.cmd, "bdelete")
            end)
          end
        end,
      }
    )
  end,
})
