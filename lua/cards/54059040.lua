-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54059040, "Eisbahn", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If a non-WATER monster(s) is Normal or Special Summoned while you control a WATER monster: Change that Summoned monster to Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
