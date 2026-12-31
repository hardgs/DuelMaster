-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19974890, "Bunch of Beast Bodies", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Change all monsters that were not Normal or Special Summoned this turn to Defense Position. For the rest of this turn, a player who controls a Defense Position monster cannot declare attacks with monsters that were Normal or Special Summoned this turn.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
