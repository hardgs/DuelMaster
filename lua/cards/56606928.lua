-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56606928, "Eternal Drought", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy all face-up Fish-Type monsters on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Fish", kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
