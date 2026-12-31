-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90873992, "Warrior Elimination", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy all Warrior monsters on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Warrior", kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
