return {
  {
    "Civitasv/cmake-tools.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function(_, opts)
      local utils = require("cmake-tools.utils")
      local softlink = utils.softlink
      -- Replace existing files and links, even if a link already targets this build.
      utils.softlink = function(src, target)
        if vim.fs.normalize(src) == vim.fs.normalize(target) then return end
        local stat = vim.uv.fs_lstat(target)
        if vim.uv.fs_stat(src) and stat then
          local ok, err = vim.uv.fs_unlink(target)
          if not ok then
            vim.notify("Cannot update CMake compile database link: " .. tostring(err), vim.log.levels.ERROR)
            return
          end
        end
        return softlink(src, target)
      end
      require("cmake-tools").setup(opts)
    end,
    ft = { "c", "cpp", "objc", "objcpp", "cuda", "cmake" },
    cmd = {
      "CMakeGenerate",
      "CMakeBuild",
      "CMakeRun",
      "CMakeRunTest",
      "CMakeClean",
      "CMakeSelectBuildType",
      "CMakeSelectBuildTarget",
      "CMakeSelectLaunchTarget",
      "CMakeSelectKit",
      "CMakeSelectConfigurePreset",
      "CMakeSelectBuildPreset",
      "CMakeSelectTestPreset",
      "CMakeSelectCwd",
      "CMakeStopExecutor",
      "CMakeStopRunner",
    },
    keys = {
      { "<F8>", "<cmd>CMakeSelectConfigurePreset<cr>", desc = "Select CMake preset", silent = true },
      { "<leader>cg", "<cmd>CMakeGenerate<cr>", desc = "CMake generate" },
      { "<leader>cb", "<cmd>CMakeBuild<cr>", desc = "CMake build" },
      { "<leader>cr", "<cmd>CMakeRun<cr>", desc = "CMake run" },
      { "<leader>ct", "<cmd>CMakeRunTest<cr>", desc = "CMake test" },
      { "<leader>cc", "<cmd>CMakeClean<cr>", desc = "CMake clean" },
      { "<leader>cv", "<cmd>CMakeSelectBuildType<cr>", desc = "CMake build type" },
      { "<leader>cB", "<cmd>CMakeSelectBuildTarget<cr>", desc = "CMake build target" },
      { "<leader>cR", "<cmd>CMakeSelectLaunchTarget<cr>", desc = "CMake launch target" },
      { "<leader>cp", "<cmd>CMakeSelectConfigurePreset<cr>", desc = "CMake configure preset" },
      { "<leader>cs", "<cmd>CMakeStopExecutor<cr>", desc = "CMake stop build" },
    },
    opts = {
      cmake_use_preset = true,
      cmake_regenerate_on_save = true,
      -- Used when the project does not supply a preset build directory.
      cmake_build_directory = "build/${variant:buildType}",
      cmake_generate_options = { "-DCMAKE_EXPORT_COMPILE_COMMANDS=ON" },
      -- Let clangd discover the active build's compilation database.
      cmake_compile_commands_options = {
        action = "soft_link",
        target = vim.uv.cwd,
      },
      cmake_executor = {
        name = "quickfix",
        opts = {
          show = "always",
          position = "botright",
          size = 12,
          auto_close_when_success = true,
        },
      },
      cmake_runner = {
        name = "terminal",
        opts = {
          split_direction = "horizontal",
          split_size = 12,
          focus = true,
          start_insert = true,
        },
      },
    },
  },
}
