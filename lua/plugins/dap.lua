return {
    "mfussenegger/nvim-dap",
    dependencies = {
        { "rcarriga/nvim-dap-ui", dependencies = { "nvim-neotest/nvim-nio" }, opts = {} },
    },
    -- Listed so <leader>fd (picker over :Dap* commands) can find and load them
    cmd = {
        "DapContinue",
        "DapNew",
        "DapToggleBreakpoint",
        "DapClearBreakpoints",
        "DapStepOver",
        "DapStepInto",
        "DapStepOut",
        "DapTerminate",
        "DapToggleRepl",
    },
    keys = {
        { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle Breakpoint" },
        { "<leader>dc", function() require("dap").continue() end, desc = "Continue / Start" },
        { "<leader>do", function() require("dap").step_over() end, desc = "Step Over" },
        { "<leader>di", function() require("dap").step_into() end, desc = "Step Into" },
        { "<leader>dO", function() require("dap").step_out() end, desc = "Step Out" },
        { "<leader>dt", function() require("dap").terminate() end, desc = "Terminate" },
        { "<leader>du", function() require("dapui").toggle() end, desc = "Toggle DAP UI" },
    },
    config = function()
        local dap, dapui = require("dap"), require("dapui")
        dap.listeners.after.event_initialized.dapui = function() dapui.open() end
        dap.listeners.before.event_terminated.dapui = function() dapui.close() end
        dap.listeners.before.event_exited.dapui = function() dapui.close() end
    end,
}
