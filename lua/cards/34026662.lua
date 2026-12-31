-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34026662, "Evo-Miracle", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 monster that was Special Summoned by the effect of an \"Evoltile\" monster; this turn, it cannot be destroyed by battle or by card effects.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "evoltile" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
