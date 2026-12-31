-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3136426, "Level Limit - Area B", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Change all face-up Level 4 or higher monsters to Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", levelMin = 4, faceUp = true }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
