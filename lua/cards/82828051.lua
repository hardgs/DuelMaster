-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82828051, "Earthquake", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Change all face-up monsters on the field to Defense Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
