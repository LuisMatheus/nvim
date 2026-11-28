return {
  {
    "nvim-orgmode/orgmode",
    event = "VeryLazy",
    ft = { "org" },
    opts = {
      org_agenda_files = { "~/org/*.org", "~/org/journal/*.org" },
      org_default_notes_file = "~/org/refile.org",
      org_todo_keywords = { "TODO", "IN-PROGRESS", "STRT", "HOLD", "WAIT", "|", "DONE", "KILL", "NO", "YES", "OKAY", "[X]" },
    },
  },
}
