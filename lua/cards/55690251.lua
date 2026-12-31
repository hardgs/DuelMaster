-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55690251, "Darklord Desire", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute Summon this card by Tributing 1 Fairy-Type monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Fairy", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 monster your opponent controls; this card loses exactly 1000 ATK, and if it does, send that target to the Graveyard.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
