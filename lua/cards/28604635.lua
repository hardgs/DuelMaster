-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28604635, "Weed Out", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Pay 500 Life Points. Destroy all face-up Attack Position Level 3 monsters.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", level = 3, faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
