-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60306104, "No Entry!!", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Change all Attack Position monsters to Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
