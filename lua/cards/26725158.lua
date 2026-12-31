-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26725158, "Exile of the Wicked", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy all Fiend monsters on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Fiend", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
