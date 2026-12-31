-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22802010, "Blind Obliteration", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Roll a six-sided die twice and destroy all face-up monsters with Levels/Ranks lower than the total roll.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
