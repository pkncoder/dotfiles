return {
  "folke/todo-comments.nvim",
  opts = {
    highlight = {
      -- Only highlight if preceded by a space or start of line (prevents LogLevel::INFO)
      comments_only = true,
    },
    search = {
      -- This regex tells ripgrep: "Match the keyword only if there is NO colon before it"
      -- The --pcre2 flag is usually required for negative lookbehinds
      args = {
        "--color=never",
        "--no-heading",
        "--with-filename",
        "--line-number",
        "--column",
        "--pcre2", -- Required for the lookbehind above
      },
      pattern = [[\s(KEYWORDS):]],
    },
  },
}
