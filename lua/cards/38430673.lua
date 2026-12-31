-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38430673, "Grand Convergence", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If you control \"Macro Cosmos\": Inflict 300 damage to your opponent and destroy all monsters on the field.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
