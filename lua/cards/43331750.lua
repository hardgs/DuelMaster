-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43331750, "Fusion Duplication", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Fusion\" or \"Polymerization\" Normal or Quick-Play Spell in either player's GY; banish that Spell, then apply that Spell's effect when that card is activated.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = { names = { "fusion", "polymerization" }, kind = "spell", isFusion = true, isQuickPlay = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
