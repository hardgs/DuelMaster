-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54976796, "Level Limit - Area A", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Change all face-up Level 3 or lower monsters to Attack Position.",
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", levelMax = 3, faceUp = true }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
