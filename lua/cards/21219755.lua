-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21219755, "Destruction Ring", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Destroy 1 face-up monster on your side of the field to inflict 1000 points of damage to both players' Life Points.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
